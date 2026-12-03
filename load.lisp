;;;; Copyright (C) 2026 Genworks International
;;;;
;;;; This program is free software: you can redistribute it and/or modify
;;;; it under the terms of the GNU Affero General Public License as
;;;; published by the Free Software Foundation, either version 3 of the
;;;; License, or (at your option) any later version.  Distributed WITHOUT
;;;; ANY WARRANTY; see <https://www.gnu.org/licenses/agpl-3.0.html>.

;;; load.lisp -- load BigText locally and publish /bigtext (plus offline PWA endpoints).

(in-package :gdl-user)

(let ((here (directory-namestring (or *load-truename* "/projects/gw/bigtext/"))))
  (gdl:cl-lite here))

(gwl:publish-gwl-app "/bigtext" (intern "APP" :bigtext))

(let ((manifest (symbol-value (intern "*BT-MANIFEST-JSON*" :bigtext)))
      (sw-js (symbol-value (intern "*BT-SW-JS*" :bigtext))))
  (net.aserve:publish :path "/bigtext/manifest.json"
                      :content-type "application/manifest+json; charset=utf-8"
                      :function (lambda (req ent)
                                  (net.aserve:with-http-response (req ent)
                                    (net.aserve:with-http-body (req ent)
                                      (write-string manifest (net.aserve:request-reply-stream req))))))
  (net.aserve:publish :path "/bigtext/sw.js"
                      :content-type "application/javascript; charset=utf-8"
                      :function (lambda (req ent)
                                  (net.aserve:with-http-response (req ent)
                                    (net.aserve:with-http-body (req ent)
                                      (write-string sw-js (net.aserve:request-reply-stream req)))))))
