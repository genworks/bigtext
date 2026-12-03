;;;; Copyright (C) 2026 Genworks International
;;;;
;;;; This program is free software: you can redistribute it and/or modify
;;;; it under the terms of the GNU Affero General Public License as
;;;; published by the Free Software Foundation, either version 3 of the
;;;; License, or (at your option) any later version.  Distributed WITHOUT
;;;; ANY WARRANTY; see <https://www.gnu.org/licenses/agpl-3.0.html>.

;;; load.lisp -- load BigText locally and publish it at /bigtext.

(in-package :gdl-user)

(let ((here (directory-namestring (or *load-truename* *default-pathname-defaults*))))
  (gdl:cl-lite here))

(gwl:publish-gwl-app "/bigtext" (intern "APP" :bigtext))
