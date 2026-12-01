;; -*- coding: utf-8; lexical-binding: t; -*-
;;; early-init.el

;; set GC for startup time improvement
(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6)

;; disable file name handler temporary
(defvar my/default-file-name-handler-alist file-name-handler-alist)
(setq file-name-handler-alist nil)

;; recover above after startup
(add-hook 'emacs-startup-hook
	  (lambda ()
	    (setq file-name-handler-alist
		  (delete-dups
		   (append file-name-handler-alist
			   my/default-file-name-handler-alist)))
	    (setq gc-cons-threshold (* 16 1024 1024)
		  gc-cons-percentage 0.1)))

;; disable unused package inits 
(setq package-enable-at-startup nill)
(when (boundp 'package-quickstart)
  (setq package-quickstart nil))

;; prefer newer .elc
(setq load-prefer-newer t)

;; disable UI element
(setq frame-inhibit-implied-resize t)
(unless (and (boundp 'initial-window-system)
             (memq initial-window-system '(mac ns)))
  (push '(menu-bar-lines . 0) default-frame-alist))
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars . nil) default-frame-alist)
(push '(horizontal-scroll-bars . nil) default-frame-alist)

(provide 'early-init)
;; early-init.el ends
