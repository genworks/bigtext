;;;; Copyright (C) 2026 Genworks International
;;;;
;;;; This program is free software: you can redistribute it and/or modify
;;;; it under the terms of the GNU Affero General Public License as
;;;; published by the Free Software Foundation, either version 3 of the
;;;; License, or (at your option) any later version.  Distributed WITHOUT
;;;; ANY WARRANTY; see <https://www.gnu.org/licenses/agpl-3.0.html>.

;;; source/app.lisp -- Prompt Lab web-app object and its head metadata.
;;; BigText in Gendl.  The deployable single file is built from source/ in
;;; file-ordering.sexp order by build/handover.lisp.
;;;
;;; No service worker and no manifest of its own: a deployed app's page
;;; lives at an address minted per visit (/sessions/<id>/), which a worker
;;; cannot keep for offline use, and the lab links each deployment's
;;; manifest itself.

(in-package :bigtext)

(defun bt-head-content ()
  "Head metadata: viewport, home-screen hints and theme color (no external fetches).  The page's
inline SVG icon comes from app's favicon-type and favicon-path slots; a deployment's home-screen
title, touch icon and manifest come from the lab's head."
  (concatenate 'string
               "<meta name=\"viewport\" content=\"width=device-width, initial-scale=1, viewport-fit=cover, interactive-widget=resizes-content\" />"
               "<meta name=\"apple-mobile-web-app-capable\" content=\"yes\" />"
               "<meta name=\"mobile-web-app-capable\" content=\"yes\" />"
               "<meta name=\"apple-mobile-web-app-status-bar-style\" content=\"black-translucent\" />"
               "<meta name=\"theme-color\" content=\"#ffffff\" id=\"bt-theme-color\" />"
               "<style>#demo-busy-overlay{display:none !important}</style>"))

(defun bt-drop-viewport-metas (html)
  "HTML without its <meta name=viewport> tags: the base page's head carries one, and BigText's
own (bt-head-content) must be the only one."
  (let ((at (or (search "name=\"viewport\"" html) (search "name='viewport'" html))))
    (if (null at)
        html
        (let ((start (search "<meta" html :end2 at :from-end t))
              (end (position #\> html :start at)))
          (if (and start end)
              (bt-drop-viewport-metas (concatenate 'string (subseq html 0 start) (subseq html (1+ end))))
              html)))))

(define-object app (prompt-lab:web-app)
  :input-slots
  ((title "BigText")
   (favicon-type "image/svg+xml")
   (favicon-path *bt-svg-favicon-data-uri*)
   (objects nil))
  :computed-slots
  ((use-tailwind? nil)
   (use-x-ite? nil)
   (use-x3dom? nil)
   (use-svgpanzoom? nil)
   (use-fontawesome? nil)
   (use-jquery? nil)
   (use-anyresize? nil)
   (use-ajax? nil)
   ;; the lab's head first (the AGPL source offer, a deployment's manifest
   ;; and icons, the demos stylesheet, the form script), as biritch does
   (additional-header-content
    (string-append (bt-drop-viewport-metas (call-next-method))
                   (bt-head-content)))
   (body (bt-render-body-html))))
