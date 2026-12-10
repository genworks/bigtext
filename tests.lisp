;;;; Copyright (C) 2026 Genworks International
;;;;
;;;; This program is free software: you can redistribute it and/or modify
;;;; it under the terms of the GNU Affero General Public License as
;;;; published by the Free Software Foundation, either version 3 of the
;;;; License, or (at your option) any later version.  Distributed WITHOUT
;;;; ANY WARRANTY; see <https://www.gnu.org/licenses/agpl-3.0.html>.

;;; tests.lisp -- Automated test suite for BigText.
;;;
;;; Usage, with the bigtext checkout at <dir>:
;;;   (load "<dir>/tests.lisp")
;;;   (bigtext-tests:run-all)

(in-package :cl-user)

(defpackage :bigtext-tests
  (:use :cl)
  (:export #:run-all))

(in-package :bigtext-tests)

(defparameter *root*
  (directory-namestring (or *load-truename* *default-pathname-defaults*)))

(defun ensure-bigtext-loaded ()
  (unless (and (find-package :bigtext)
               (fboundp (find-symbol "BT-RENDER-BODY-HTML" :bigtext)))
    (load (merge-pathnames "load.lisp" *root*))))

(defun sym (name)
  (or (find-symbol name :bigtext)
      (error "Symbol ~a not found in :bigtext" name)))

(defun count-matches (needle haystack)
  (loop with n = 0
        for at = (search needle haystack) then (search needle haystack :start2 (1+ at))
        while at do (incf n)
        finally (return n)))

(defun val (name) (symbol-value (sym name)))
(defun call-bt (name &rest args) (apply (symbol-function (sym name)) args))

(defvar *pass-count* 0)
(defvar *fail-count* 0)
(defvar *failures* nil)

(defmacro check (desc form)
  `(if ,form
       (incf *pass-count*)
       (progn
         (incf *fail-count*)
         (push (format nil "FAIL: ~a (~s)" ,desc ',form) *failures*))))

(defun test-themes-catalog ()
  (let ((cats (val "*BT-THEME-CATEGORIES*"))
        (themes (val "*BT-THEMES*")))
    (check "6 theme categories defined" (= 6 (length cats)))
    (check "23 themes defined" (= 23 (length themes)))
    (check "theme ids are unique"
           (= (length themes)
              (length (remove-duplicates (mapcar (lambda (th) (getf th :id)) themes) :test #'string=))))
    (dolist (cat-id '("classics" "colorful" "retro" "seasons" "digital" "authentics"))
      (check (format nil "category ~a has themes" cat-id)
             (plusp (length (call-bt "BT-THEMES-IN-CATEGORY" cat-id)))))
    (dolist (required '("light" "pure-black" "dark" "danger" "amber"
                        "night" "twilight" "dawn" "electric" "cobalt"
                        "miami-night" "pixel-white" "pixel-lime" "pixel-matrix"
                        "night-snow" "summer-dawn" "sky"
                        "cyber" "led-white" "led-red" "led-green"
                        "paper" "blackboard"))
      (let ((th (call-bt "BT-FIND-THEME" required)))
        (check (format nil "theme ~a exists and valid" required)
               (and (string= required (getf th :id))
                    (stringp (getf th :name))
                    (stringp (getf th :bg))
                    (stringp (getf th :fg))
                    (stringp (getf th :theme-color))))))
    (let ((css (call-bt "BT-THEME-CSS"))
          (meta (call-bt "BT-THEMES-META-JSON")))
      (check "theme CSS contains all themes" (and (search "blackboard" css) (search "led-green" css)))
      (check "theme metadata JSON valid shape"
             (and (char= (char meta 0) #\{)
                  (char= (char meta (1- (length meta))) #\})
                  (search "\"blackboard\"" meta))))))

(defun test-escaping-and-security ()
  (let ((escaped (call-bt "BT-ESC-HTML" "<script>alert('x' & \"y\")</script>")))
    (check "HTML escaping neutralizes tags" (not (search "<script>" escaped)))
    (check "HTML escaping encodes quotes and ampersands"
           (and (search "&lt;script&gt;" escaped)
                (search "&amp;" escaped)
                (search "&quot;" escaped)
                (search "&#39;" escaped))))
  (let ((js-esc (call-bt "BT-ESC-JS-STRING" "a\"b\\c<script>")))
    (check "JS string escaping neutralizes quotes and tags"
           (and (search "\\\"" js-esc)
                (search "\\\\" js-esc)
                (not (search "<script>" js-esc))))))

(defun test-svg-and-page-markup ()
  (dolist (svg-name '("*BT-SVG-SETTINGS*" "*BT-SVG-PALETTE*" "*BT-SVG-TRASH*"
                      "*BT-SVG-SPEAKER*" "*BT-SVG-VOICE-TUNE*" "*BT-SVG-SAVE*"
                      "*BT-SVG-SIGNBOARD*" "*BT-SVG-BACK*" "*BT-SVG-CONTRAST*"
                      "*BT-SVG-FLASH*" "*BT-SVG-FLIP*" "*BT-SVG-FIT*"
                      "*BT-SVG-SCROLL-LEFT*" "*BT-SVG-SCROLL-UP*"
                      "*BT-SVG-LINK*" "*BT-SVG-QR*"))
    (let ((s (val svg-name)))
      (check (format nil "SVG ~a well-formed" svg-name)
             (and (search "<svg " s) (search "</svg>" s)))))
  (let* ((body (call-bt "BT-RENDER-BODY-HTML"))
         (js (val "*BT-CLIENT-JS*")))
    (check "page includes core editor & display DOM"
           (and (search "id=\"bt-root\"" body)
                (search "id=\"bt-input\"" body)
                (search "id=\"bt-toolbar\"" body)
                (search "id=\"bt-display\"" body)
                (search "id=\"bt-sheet-themes\"" body)
                (search "id=\"bt-sheet-saved\"" body)
                (search "id=\"bt-sheet-voice\"" body)
                (search "id=\"bt-sheet-settings\"" body)
                (search "id=\"bt-sheet-qr\"" body)))
    (check "display mode claims Screen stays on only from the wake lock's grant"
           (and (search "Tap anywhere to hide.</div>" body)
                (not (search "Screen stays on. Tap anywhere to hide.</div>" body))
                (search "Screen stays on. Tap anywhere to hide." js)
                (search "cannot keep the screen on" js)
                (search "was refused" js)))
    (check "zero ad banners or paywall upsells"
           (and (not (search "Remove ads" body :test #'char-equal))
                (not (search "BigText Premium" body :test #'char-equal))
                (not (search "Rate this app" body :test #'char-equal))))
    (check "colophon credits Gendl and AGPL-3.0"
           (and (search "https://genworks.com" body)
                (search "AGPL-3.0" body)))
    (check "Parenscript includes pure-JS QR encoder & wake lock"
           (and (search "BigTextQrSvg" js)
                (search "wakeLock" js)
                (search "visualViewport" js)
                (search "speechSynthesis" js)))
    (check "speech defaults to on-device voices and says so"
           (and (search "localService" js)
                (search "id=\"bt-voice-note\"" body)
                (search "sends the spoken text to its provider" body)
                (not (search "stays on your device" body))))
    (check "with no voice list, the note says the default voice may not be on-device"
           (search "cannot tell whether that voice is on-device" js))
    (check "speech reliability guards (GC ref, generation, keepalive, voiceschanged, resume)"
           (and (search "activeUtterance" js)
                (search "speakGen" js)
                (search "speakKeepalive" js)
                (search "voiceschanged" js)
                (search "SpeechSynthesisUtterance" js)
                (search ".resume()" js)))
    (check "voice & tone UI presets, sliders, quick picker, and chime exist"
           (and (search "id=\"bt-btn-voice\"" body)
                (search "id=\"bt-voice-select\"" body)
                (search "id=\"bt-tone-grid\"" body)
                (search "id=\"bt-pitch-range\"" body)
                (search "id=\"bt-rate-range\"" body)
                (search "id=\"bt-opt-chime\"" body)
                (search "id=\"bt-btn-use-online\"" body)
                (search "id=\"bt-settings-voice-btn\"" body)
                (search "data-tone=\"warm\"" body)
                (search "data-tone=\"lively\"" body)
                (search "AudioContext" js)
                (search "bt-tone" js)
                (search "bt-pitch" js)
                (search "bt-rate" js)))
    (check "share link: deployment root on its own host, deployment path elsewhere"
           (and (search "hostLabel === d" js)
                (search "'/prompt-lab/d/'" js)))
    (check "QR refuses a link over capacity, visibly, instead of truncating it"
           (and (search "too long for a QR code" js)
                (not (search "slice(0, maxBytes)" js))))
    (check "no service worker and no manifest of its own"
           (and (not (search "serviceWorker" js))
                (not (search "rel=\"manifest\"" (call-bt "BT-HEAD-CONTENT")))))))

(defun test-http-smoke ()
  (let* ((port (or (ignore-errors (socket:local-port (net.aserve:wserver-socket gwl::*http-server*)))
                   (and (boundp 'gwl:*http-port*) (integerp gwl:*http-port*) gwl:*http-port*)
                   9080)))
    (gwl:publish-gwl-app "/bigtext" (sym "APP"))
    (multiple-value-bind (body status)
        (net.aserve.client:do-http-request (format nil "http://127.0.0.1:~a/bigtext" port)
          :redirect 5 :timeout 30)
      (check "HTTP GET /bigtext returns 200" (eql status 200))
      (check "HTTP response has complete HTML and home-screen meta"
             (and (search "</html>" body :test #'char-equal)
                  (search "apple-mobile-web-app-capable" body)
                  (search "bt-theme-color" body)
                  (search "bt-root" body)))
      (check "HTTP response keeps the lab's head content (demos stylesheet)"
             (search "demos-style.css" body))
      (check "HTTP response has exactly one viewport meta, and pinch-zoom is allowed"
             (and (= 1 (count-matches "name=\"viewport\"" body))
                  (zerop (count-matches "name='viewport'" body))
                  (not (search "maximum-scale" body))
                  (not (search "user-scalable" body))))
      (check "HTTP response has zero external CDN dependencies"
             (and (not (search "fonts.googleapis.com" body))
                  (not (search "cdn.jsdelivr.net" body))
                  (not (search "unpkg.com" body)))))))

(defun test-handover-admission ()
  (let ((out "/tmp/bigtext-test-handover.lisp"))
    (unwind-protect
         (progn
           (load (merge-pathnames "build/handover.lisp" *root*))
           (load (merge-pathnames "admit.lisp" *root*))
           (multiple-value-bind (path len)
               (uiop:symbol-call :bigtext-build :write-handover out :root *root* :commit "test")
             (check "handover written under 3 MB cap" (and path (< len (* 3 1024 1024))))
             (let ((src (uiop:read-file-string out)))
               (check "handover has no in-package lines" (not (search "(in-package" src)))
               (check "handover has no raw control chars"
                      (not (find-if (lambda (ch)
                                      (let ((c (char-code ch)))
                                        (and (< c 32) (not (member c '(9 10 13))))))
                                    src))))
             (let ((res (uiop:symbol-call :bigtext-admit :check out)))
               (check "handover admitted cleanly with zero warnings"
                      (and (getf res :admitted) (null (getf res :warnings)))))))
      (ignore-errors (delete-file out)))))

(defun run-all ()
  (ensure-bigtext-loaded)
  (let ((*pass-count* 0)
        (*fail-count* 0)
        (*failures* nil))
    (test-themes-catalog)
    (test-escaping-and-security)
    (test-svg-and-page-markup)
    (test-http-smoke)
    (test-handover-admission)
    (let ((ok (zerop *fail-count*))
          (failures (reverse *failures*)))
      (when failures
        (format t "~&BigText test failures:~{~%  ~a~}~%" failures))
      (list :ok ok :passed *pass-count* :failed *fail-count* :failures failures))))
