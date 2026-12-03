;;;; Copyright (C) 2026 Genworks International
;;;;
;;;; This program is free software: you can redistribute it and/or modify
;;;; it under the terms of the GNU Affero General Public License as
;;;; published by the Free Software Foundation, either version 3 of the
;;;; License, or (at your option) any later version.  Distributed WITHOUT
;;;; ANY WARRANTY; see <https://www.gnu.org/licenses/agpl-3.0.html>.

;;; build/handover.lisp -- assemble the single Prompt Lab deployable file from source/.

(defpackage :bigtext-build
  (:use :cl)
  (:export #:handover-text #:write-handover #:*root*))

(in-package :bigtext-build)

(defparameter *root*
  (let ((here (or *load-truename* *default-pathname-defaults*)))
    (make-pathname :name nil :type nil :version nil
                   :directory (butlast (pathname-directory here))
                   :defaults here))
  "The codebase's directory: the parent of build/.")

(defparameter *left-out* '("package")
  "Files of bigtext's ordering that are not part of the deployed file.")

(defun file-text (path)
  (with-open-file (in path :external-format :utf-8)
    (let* ((s (make-string (file-length in)))
           (n (read-sequence s in)))
      (subseq s 0 n))))

(defun ordering (root)
  (with-open-file (in (merge-pathnames "source/file-ordering.sexp" root))
    (read in)))

(defun body (package name text)
  "TEXT from the line after its in-package line for PACKAGE; an error when it has none, or another."
  (let* ((line (format nil "(in-package :~a)" package))
         (at (search (format nil "~a~%" line) text)))
    (unless (and at (or (zerop at) (char= (char text (1- at)) #\Newline)))
      (error "~a.lisp has no line ~s." name line))
    (let ((rest (subseq text (+ at (length line) 1))))
      (when (search "(in-package" rest)
        (error "~a.lisp has a second in-package form." name))
      rest)))

(defun codebase-text (package root left-out out)
  (dolist (name (ordering root))
    (unless (member name left-out :test #'string=)
      (write-string (body package name (file-text (merge-pathnames (format nil "source/~a.lisp" name) root))) out))))

(defun handover-text (&key (root *root*) commit)
  "The deployable file's text: bigtext's ordering's files (except package.lisp), each from
the line after its in-package line.  With COMMIT, one comment line naming it comes first."
  (with-output-to-string (o)
    (when commit
      (format o ";; Built from genworks/bigtext at commit ~a by build/handover.lisp.~%" commit))
    (codebase-text "bigtext" root *left-out* o)))

(defun write-handover (path &key (root *root*) commit)
  "Write the deployable file to PATH (see handover-text); return PATH and its length in characters."
  (let ((text (handover-text :root root :commit commit)))
    (with-open-file (o path :direction :output :if-exists :supersede :external-format :utf-8)
      (write-string text o))
    (values path (length text))))
