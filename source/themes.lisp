;;;; Copyright (C) 2026 Genworks International
;;;;
;;;; This program is free software: you can redistribute it and/or modify
;;;; it under the terms of the GNU Affero General Public License as
;;;; published by the Free Software Foundation, either version 3 of the
;;;; License, or (at your option) any later version.  Distributed WITHOUT
;;;; ANY WARRANTY; see <https://www.gnu.org/licenses/agpl-3.0.html>.

;;; source/themes.lisp -- Theme catalog (23 free themes across 6 categories) and CSS generation.
;;; BigText in Gendl.  The deployable single file is built from source/ in
;;; file-ordering.sexp order by build/handover.lisp.

(in-package :bigtext)

(defun bt-esc-html (s)
  "Escape HTML special characters in S."
  (let ((str (if (stringp s) s (princ-to-string s))))
    (with-output-to-string (out)
      (loop for ch across str
            do (case ch
                 (#\& (write-string "&amp;" out))
                 (#\< (write-string "&lt;" out))
                 (#\> (write-string "&gt;" out))
                 (#\" (write-string "&quot;" out))
                 (#\' (write-string "&#39;" out))
                 (otherwise (write-char ch out)))))))

(defun bt-esc-js-string (s)
  "Escape S for inclusion inside a JavaScript double-quoted string literal."
  (let ((str (if (stringp s) s (princ-to-string s))))
    (with-output-to-string (out)
      (loop for ch across str
            do (case ch
                 (#\\ (write-string "\\\\" out))
                 (#\" (write-string "\\\"" out))
                 (#\Newline (write-string "\\n" out))
                 (#\Return (write-string "\\r" out))
                 (#\Tab (write-string "\\t" out))
                 (#\< (write-string "\\u003c" out))
                 (#\> (write-string "\\u003e" out))
                 (otherwise (write-char ch out)))))))

(defparameter *bt-svg-snow-bg*
  "url(\"data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='220' height='220' viewBox='0 0 220 220'%3E%3Cg fill='%23ffffff'%3E%3Ccircle cx='24' cy='28' r='2.1' opacity='.75'/%3E%3Ccircle cx='78' cy='18' r='1.3' opacity='.5'/%3E%3Ccircle cx='146' cy='34' r='2.4' opacity='.8'/%3E%3Ccircle cx='196' cy='22' r='1.5' opacity='.55'/%3E%3Ccircle cx='48' cy='82' r='1.6' opacity='.6'/%3E%3Ccircle cx='112' cy='70' r='2.6' opacity='.85'/%3E%3Ccircle cx='178' cy='88' r='1.4' opacity='.5'/%3E%3Ccircle cx='18' cy='138' r='1.8' opacity='.65'/%3E%3Ccircle cx='88' cy='148' r='2.2' opacity='.75'/%3E%3Ccircle cx='154' cy='132' r='1.3' opacity='.45'/%3E%3Ccircle cx='204' cy='156' r='2.0' opacity='.7'/%3E%3Ccircle cx='42' cy='194' r='2.3' opacity='.8'/%3E%3Ccircle cx='124' cy='202' r='1.5' opacity='.55'/%3E%3Ccircle cx='184' cy='196' r='1.8' opacity='.6'/%3E%3C/g%3E%3C/svg%3E\")")

(defparameter *bt-svg-cyber-bg*
  "url(\"data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='160' height='160' viewBox='0 0 160 160'%3E%3Cg fill='none' stroke='%23d8be00' stroke-width='1.4' opacity='.75'%3E%3Cpath d='M0 24 H36 L48 36 H96 L112 20 H160'/%3E%3Cpath d='M0 72 H22 L38 88 H74 L86 76 H128 L142 90 H160'/%3E%3Cpath d='M0 128 H52 L66 114 H116 L130 128 H160'/%3E%3Cpath d='M28 0 V18 L40 30 V58 L24 74 V110'/%3E%3Cpath d='M92 0 V28 L106 42 V94 L94 106 V160'/%3E%3Cpath d='M138 0 V46 L124 60 V108 L144 128 V160'/%3E%3Ccircle cx='48' cy='36' r='3' fill='%23f5dc16'/%3E%3Ccircle cx='96' cy='36' r='3' fill='%23f5dc16'/%3E%3Ccircle cx='38' cy='88' r='3' fill='%23f5dc16'/%3E%3Ccircle cx='128' cy='76' r='3' fill='%23f5dc16'/%3E%3Ccircle cx='66' cy='114' r='3' fill='%23f5dc16'/%3E%3Ccircle cx='130' cy='128' r='3' fill='%23f5dc16'/%3E%3C/g%3E%3C/svg%3E\")")

(defparameter *bt-svg-paper-bg*
  "url(\"data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='140' height='140' viewBox='0 0 140 140'%3E%3Cg fill='%239c7b56' opacity='.07'%3E%3Ccircle cx='14' cy='22' r='1'/%3E%3Ccircle cx='46' cy='12' r='0.8'/%3E%3Ccircle cx='88' cy='34' r='1.1'/%3E%3Ccircle cx='122' cy='18' r='0.9'/%3E%3Ccircle cx='30' cy='68' r='0.9'/%3E%3Ccircle cx='72' cy='58' r='1.2'/%3E%3Ccircle cx='110' cy='76' r='0.8'/%3E%3Ccircle cx='20' cy='112' r='1.1'/%3E%3Ccircle cx='64' cy='104' r='0.8'/%3E%3Ccircle cx='104' cy='126' r='1'/%3E%3Cpath d='M6 44 Q38 42 74 45 T136 43' fill='none' stroke='%239c7b56' stroke-width='.6' opacity='.45'/%3E%3Cpath d='M4 96 Q44 98 84 95 T138 97' fill='none' stroke='%239c7b56' stroke-width='.6' opacity='.4'/%3E%3C/g%3E%3C/svg%3E\")")

(defparameter *bt-svg-chalk-bg*
  "url(\"data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='180' height='180' viewBox='0 0 180 180'%3E%3Cg fill='%23ffffff' opacity='.06'%3E%3Ccircle cx='26' cy='34' r='1.2'/%3E%3Ccircle cx='68' cy='20' r='0.8'/%3E%3Ccircle cx='118' cy='46' r='1.1'/%3E%3Ccircle cx='158' cy='28' r='0.9'/%3E%3Ccircle cx='42' cy='88' r='1.4'/%3E%3Ccircle cx='96' cy='76' r='0.9'/%3E%3Ccircle cx='144' cy='96' r='1.2'/%3E%3Ccircle cx='22' cy='144' r='1'/%3E%3Ccircle cx='82' cy='138' r='1.3'/%3E%3Ccircle cx='134' cy='158' r='0.9'/%3E%3Cpath d='M12 60 Q64 48 124 64' fill='none' stroke='%23ffffff' stroke-width='10' stroke-linecap='round' opacity='.35'/%3E%3Cpath d='M48 128 Q106 116 168 132' fill='none' stroke='%23ffffff' stroke-width='12' stroke-linecap='round' opacity='.28'/%3E%3C/g%3E%3C/svg%3E\")")

(defparameter *bt-theme-categories*
  '((:id "classics"   :label "Classics"   :icon "&#10024;")
    (:id "colorful"   :label "Colorful"   :icon "&#127912;")
    (:id "retro"      :label "Retro"      :icon "&#128377;")
    (:id "seasons"    :label "Seasons"    :icon "&#10052;&#9728;")
    (:id "digital"    :label "Digital"    :icon "&#128223;")
    (:id "authentics" :label "Authentics" :icon "&#9997;"))
  "Ordered list of theme categories matching the BigText themes sheet.")

(defparameter *bt-themes*
  (list
   ;; Classics
   (list :id "light" :name "Light" :card-label "Light" :category "classics"
         :theme-color "#ffffff" :is-dark nil
         :bg "#ffffff" :fg "#000000" :caret "#19539e"
         :bar-bg "rgba(255,255,255,0.96)" :bar-fg "#19539e" :bar-border "rgba(0,0,0,0.06)"
         :font "system-ui,-apple-system,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif"
         :weight "800" :tracking "-0.02em" :shadow "none" :overlay "none")
   (list :id "pure-black" :name "Pure Black" :card-label "Pure Black" :category "classics"
         :theme-color "#000000" :is-dark t
         :bg "#000000" :fg "#ffffff" :caret "#60a5fa"
         :bar-bg "rgba(0,0,0,0.96)" :bar-fg "#93c5fd" :bar-border "rgba(255,255,255,0.12)"
         :font "system-ui,-apple-system,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif"
         :weight "800" :tracking "-0.02em" :shadow "none" :overlay "none")
   (list :id "dark" :name "Dark" :card-label "Dark" :category "classics"
         :theme-color "#151517" :is-dark t
         :bg "#151517" :fg "#f4f4f6" :caret "#60a5fa"
         :bar-bg "rgba(21,21,23,0.96)" :bar-fg "#93c5fd" :bar-border "rgba(255,255,255,0.10)"
         :font "system-ui,-apple-system,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif"
         :weight "800" :tracking "-0.02em" :shadow "none" :overlay "none")
   (list :id "danger" :name "Danger" :card-label "Danger" :category "classics"
         :theme-color "#e53935" :is-dark t
         :bg "#e53935" :fg "#ffffff" :caret "#ffe082"
         :bar-bg "rgba(183,28,28,0.92)" :bar-fg "#ffffff" :bar-border "rgba(255,255,255,0.18)"
         :font "system-ui,-apple-system,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif"
         :weight "800" :tracking "-0.015em" :shadow "0 2px 10px rgba(0,0,0,0.18)" :overlay "none")
   (list :id "amber" :name "Amber" :card-label "Amber" :category "classics"
         :theme-color "#f5a623" :is-dark nil
         :bg "linear-gradient(160deg,#f7b232 0%,#f5a623 55%,#e59412 100%)"
         :fg "#1a1200" :caret "#1a1200"
         :bar-bg "rgba(232,150,18,0.92)" :bar-fg "#1a1200" :bar-border "rgba(0,0,0,0.10)"
         :font "system-ui,-apple-system,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif"
         :weight "800" :tracking "-0.015em" :shadow "none" :overlay "none")

   ;; Colorful
   (list :id "night" :name "Night" :card-label "Night" :category "colorful"
         :theme-color "#132238" :is-dark t
         :bg "linear-gradient(155deg,#0f172a 0%,#1d314d 54%,#101d30 100%)"
         :fg "#ffffff" :caret "#7dd3fc"
         :bar-bg "rgba(15,23,42,0.88)" :bar-fg "#bae6fd" :bar-border "rgba(255,255,255,0.12)"
         :font "system-ui,-apple-system,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif"
         :weight "800" :tracking "-0.015em" :shadow "0 2px 14px rgba(0,0,0,0.35)" :overlay "none")
   (list :id "twilight" :name "Twilight" :card-label "Twilight" :category "colorful"
         :theme-color "#59365c" :is-dark t
         :bg "linear-gradient(155deg,#482d5a 0%,#6d415d 52%,#8d5948 100%)"
         :fg "#ffffff" :caret "#fde68a"
         :bar-bg "rgba(62,36,68,0.86)" :bar-fg "#fde68a" :bar-border "rgba(255,255,255,0.14)"
         :font "system-ui,-apple-system,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif"
         :weight "800" :tracking "-0.015em" :shadow "0 2px 12px rgba(0,0,0,0.28)" :overlay "none")
   (list :id "dawn" :name "Dawn" :card-label "Dawn" :category "colorful"
         :theme-color "#e4e3f6" :is-dark nil
         :bg "linear-gradient(168deg,#d7e5fa 0%,#f0e2f5 52%,#fde2da 100%)"
         :fg "#1c2230" :caret "#19539e"
         :bar-bg "rgba(255,255,255,0.78)" :bar-fg "#19539e" :bar-border "rgba(0,0,0,0.08)"
         :font "system-ui,-apple-system,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif"
         :weight "800" :tracking "-0.015em" :shadow "none" :overlay "none")
   (list :id "electric" :name "Electric" :card-label "Electric" :category "colorful"
         :theme-color "#f2e500" :is-dark nil
         :bg "linear-gradient(155deg,#d8c800 0%,#f5e800 50%,#fff338 100%)"
         :fg "#141400" :caret "#141400"
         :bar-bg "rgba(222,208,0,0.90)" :bar-fg "#141400" :bar-border "rgba(0,0,0,0.10)"
         :font "system-ui,-apple-system,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif"
         :weight "900" :tracking "-0.02em" :shadow "none" :overlay "none")
   (list :id "cobalt" :name "Cobalt" :card-label "Cobalt" :category "colorful"
         :theme-color "#1042b8" :is-dark t
         :bg "linear-gradient(155deg,#082b82 0%,#1044bc 55%,#1b5be2 100%)"
         :fg "#ffffff" :caret "#93c5fd"
         :bar-bg "rgba(8,36,112,0.88)" :bar-fg "#dbeafe" :bar-border "rgba(255,255,255,0.16)"
         :font "system-ui,-apple-system,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif"
         :weight "800" :tracking "-0.015em" :shadow "0 2px 12px rgba(0,0,0,0.28)" :overlay "none")

   ;; Retro
   (list :id "miami-night" :name "Miami Night" :card-label "Miami Night" :category "retro"
         :theme-color "#18066e" :is-dark t
         :bg "linear-gradient(165deg,#12045c 0%,#1d077d 56%,#2c0b72 100%)"
         :fg "#ff26bc" :caret "#38f9ff"
         :bar-bg "rgba(18,4,82,0.92)" :bar-fg "#ff7be0" :bar-border "rgba(255,38,188,0.28)"
         :font "'Trebuchet MS','Segoe UI',system-ui,sans-serif"
         :weight "800" :tracking "0.02em"
         :shadow "0 0 10px rgba(255,38,188,0.62), 0 0 26px rgba(255,38,188,0.30)" :overlay "none")
   (list :id "pixel-white" :name "Pixel White" :card-label "PIXEL White" :category "retro"
         :theme-color "#000000" :is-dark t
         :bg "#000000" :fg "#ffffff" :caret "#ffffff"
         :bar-bg "rgba(10,10,12,0.96)" :bar-fg "#ffffff" :bar-border "rgba(255,255,255,0.16)"
         :font "ui-monospace,'Cascadia Mono','SFMono-Regular',Menlo,Consolas,'Courier New',monospace"
         :weight "800" :tracking "0.06em" :shadow "0 0 1px rgba(255,255,255,0.6)" :overlay "pixel")
   (list :id "pixel-lime" :name "Pixel Lime" :card-label "PIXEL Lime" :category "retro"
         :theme-color "#9bc41d" :is-dark nil
         :bg "#9bc41d" :fg "#1b2a06" :caret "#1b2a06"
         :bar-bg "rgba(138,176,22,0.94)" :bar-fg "#1b2a06" :bar-border "rgba(27,42,6,0.16)"
         :font "ui-monospace,'Cascadia Mono','SFMono-Regular',Menlo,Consolas,'Courier New',monospace"
         :weight "800" :tracking "0.06em" :shadow "none" :overlay "pixel-light")
   (list :id "pixel-matrix" :name "Pixel Matrix" :card-label "PIXEL Matrix" :category "retro"
         :theme-color "#000000" :is-dark t
         :bg "#000000" :fg "#39ff4a" :caret "#39ff4a"
         :bar-bg "rgba(4,12,6,0.96)" :bar-fg "#39ff4a" :bar-border "rgba(57,255,74,0.24)"
         :font "ui-monospace,'Cascadia Mono','SFMono-Regular',Menlo,Consolas,'Courier New',monospace"
         :weight "800" :tracking "0.06em"
         :shadow "0 0 10px rgba(57,255,74,0.52), 0 0 22px rgba(57,255,74,0.22)" :overlay "pixel")

   ;; Seasons
   (list :id "night-snow" :name "Night Snow" :card-label "Night Snow" :category "seasons"
         :theme-color "#132030" :is-dark t
         :bg (format nil "~a, linear-gradient(175deg,#101c2b 0%,#1a2c42 60%,#122031 100%)" *bt-svg-snow-bg*)
         :fg "#ffffff" :caret "#bae6fd"
         :bar-bg "rgba(16,28,43,0.88)" :bar-fg "#e0f2fe" :bar-border "rgba(255,255,255,0.14)"
         :font "system-ui,-apple-system,'Segoe UI',Roboto,sans-serif"
         :weight "800" :tracking "-0.01em" :shadow "0 2px 14px rgba(0,0,0,0.45)" :overlay "none")
   (list :id "summer-dawn" :name "Summer Dawn" :card-label "Summer Dawn" :category "seasons"
         :theme-color "#f3dfea" :is-dark nil
         :bg "linear-gradient(170deg,#d5e3fc 0%,#f5dfec 54%,#fee8dc 100%)"
         :fg "#1d2432" :caret "#19539e"
         :bar-bg "rgba(255,255,255,0.78)" :bar-fg "#19539e" :bar-border "rgba(0,0,0,0.08)"
         :font "'Segoe UI',system-ui,-apple-system,Roboto,sans-serif"
         :weight "700" :tracking "-0.01em" :shadow "none" :overlay "none")
   (list :id "sky" :name "Sky" :card-label "Sky" :category "seasons"
         :theme-color "#4ea1f3" :is-dark t
         :bg "radial-gradient(ellipse at 20% 25%,rgba(255,255,255,0.28) 0%,transparent 48%), radial-gradient(ellipse at 82% 72%,rgba(255,255,255,0.22) 0%,transparent 52%), linear-gradient(175deg,#338ae4 0%,#5aaef8 55%,#8bc8ff 100%)"
         :fg "#ffffff" :caret "#ffffff"
         :bar-bg "rgba(35,112,202,0.82)" :bar-fg "#ffffff" :bar-border "rgba(255,255,255,0.22)"
         :font "system-ui,-apple-system,'Segoe UI',Roboto,sans-serif"
         :weight "800" :tracking "-0.015em" :shadow "0 2px 12px rgba(15,65,135,0.25)" :overlay "none")

   ;; Digital
   (list :id "cyber" :name "Cyber" :card-label "Cyber" :category "digital"
         :theme-color "#f5dc16" :is-dark nil
         :bg (format nil "~a, linear-gradient(160deg,#f8e325 0%,#f5dc16 55%,#ebd00c 100%)" *bt-svg-cyber-bg*)
         :fg "#111111" :caret "#111111"
         :bar-bg "rgba(235,208,12,0.92)" :bar-fg "#111111" :bar-border "rgba(0,0,0,0.14)"
         :font "'Trebuchet MS','Segoe UI',ui-monospace,Consolas,sans-serif"
         :weight "800" :tracking "0.02em" :shadow "none" :overlay "none")
   (list :id "led-white" :name "LED White" :card-label "LED White" :category "digital"
         :theme-color "#050507" :is-dark t
         :bg "#050507" :fg "#f8fafc" :caret "#f8fafc"
         :bar-bg "rgba(8,8,12,0.96)" :bar-fg "#e2e8f0" :bar-border "rgba(255,255,255,0.15)"
         :font "ui-monospace,'Cascadia Mono','SFMono-Regular',Menlo,Consolas,'Courier New',monospace"
         :weight "800" :tracking "0.08em"
         :shadow "0 0 10px rgba(248,250,252,0.58), 0 0 24px rgba(248,250,252,0.22)" :overlay "led")
   (list :id "led-red" :name "LED Red" :card-label "LED Red" :category "digital"
         :theme-color "#050507" :is-dark t
         :bg "#050507" :fg "#ff2b2b" :caret "#ff6b6b"
         :bar-bg "rgba(12,4,4,0.96)" :bar-fg "#ff5c5c" :bar-border "rgba(255,43,43,0.24)"
         :font "ui-monospace,'Cascadia Mono','SFMono-Regular',Menlo,Consolas,'Courier New',monospace"
         :weight "800" :tracking "0.08em"
         :shadow "0 0 12px rgba(255,43,43,0.72), 0 0 26px rgba(255,43,43,0.30)" :overlay "led")
   (list :id "led-green" :name "LED Green" :card-label "LED Green" :category "digital"
         :theme-color "#050507" :is-dark t
         :bg "#050507" :fg "#24ee52" :caret "#5cff80"
         :bar-bg "rgba(4,12,6,0.96)" :bar-fg "#4ade80" :bar-border "rgba(36,238,82,0.24)"
         :font "ui-monospace,'Cascadia Mono','SFMono-Regular',Menlo,Consolas,'Courier New',monospace"
         :weight "800" :tracking "0.08em"
         :shadow "0 0 12px rgba(36,238,82,0.68), 0 0 26px rgba(36,238,82,0.28)" :overlay "led")

   ;; Authentics
   (list :id "paper" :name "Paper" :card-label "Paper" :category "authentics"
         :theme-color "#faf0e1" :is-dark nil
         :bg (format nil "radial-gradient(ellipse at center,transparent 56%,rgba(166,124,82,0.24) 100%), ~a, #faf0e1" *bt-svg-paper-bg*)
         :fg "#231a12" :caret "#7c4a1e"
         :bar-bg "rgba(246,234,216,0.94)" :bar-fg "#5a3921" :bar-border "rgba(90,57,33,0.14)"
         :font "Georgia,'Palatino Linotype','Book Antiqua',Palatino,serif"
         :weight "700" :tracking "-0.01em" :shadow "none" :overlay "none")
   (list :id "blackboard" :name "Blackboard" :card-label "Blackboard" :category "authentics"
         :theme-color "#223a32" :is-dark t
         :bg (format nil "radial-gradient(ellipse at center,rgba(255,255,255,0.06) 0%,transparent 58%,rgba(0,0,0,0.34) 100%), ~a, linear-gradient(160deg,#254037 0%,#1f362e 55%,#182b25 100%)" *bt-svg-chalk-bg*)
         :fg "#f4f7f2" :caret "#fef08a"
         :bar-bg "rgba(24,43,37,0.92)" :bar-fg "#e2efe9" :bar-border "rgba(255,255,255,0.14)"
         :font "'Trebuchet MS',Georgia,system-ui,sans-serif"
         :weight "700" :tracking "0.005em"
         :shadow "0 0 3px rgba(255,255,255,0.26)" :overlay "none"))
  "All 23 BigText themes, unlocked and free.")

(defun bt-find-theme (id)
  "Return the theme plist for ID, or the default Light theme."
  (or (find id *bt-themes* :key (lambda (th) (getf th :id)) :test #'string=)
      (first *bt-themes*)))

(defun bt-themes-in-category (cat-id)
  "Return all themes belonging to category CAT-ID in catalog order."
  (remove-if-not (lambda (th) (string= cat-id (getf th :category))) *bt-themes*))

(defun bt-theme-css ()
  "Generate CSS custom-property rules for all themes."
  (with-output-to-string (out)
    (dolist (th *bt-themes*)
      (format out
              "#bt-root[data-theme=\"~a\"],.bt-tcard[data-theme=\"~a\"]{--bt-bg:~a;--bt-fg:~a;--bt-caret:~a;--bt-bar-bg:~a;--bt-bar-fg:~a;--bt-bar-border:~a;--bt-font:~a;--bt-weight:~a;--bt-tracking:~a;--bt-shadow:~a}~%"
              (getf th :id) (getf th :id)
              (getf th :bg) (getf th :fg) (getf th :caret)
              (getf th :bar-bg) (getf th :bar-fg) (getf th :bar-border)
              (getf th :font) (getf th :weight) (getf th :tracking) (getf th :shadow)))))

(defun bt-themes-meta-json ()
  "Return a compact JSON object mapping theme id -> {themeColor, isDark, overlay, name}."
  (with-output-to-string (out)
    (write-char #\{ out)
    (loop for th in *bt-themes*
          for i from 0
          do (when (plusp i) (write-char #\, out))
             (format out "\"~a\":{\"themeColor\":\"~a\",\"isDark\":~a,\"overlay\":\"~a\",\"name\":\"~a\"}"
                     (bt-esc-js-string (getf th :id))
                     (bt-esc-js-string (getf th :theme-color))
                     (if (getf th :is-dark) "true" "false")
                     (bt-esc-js-string (getf th :overlay))
                     (bt-esc-js-string (getf th :name))))
    (write-char #\} out)))
