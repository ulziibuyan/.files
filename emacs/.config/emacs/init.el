;;; -*- lexical-binding: t -*-

(add-to-list 'package-archives
             '("melpa-stable" . "https://stable.melpa.org/packages/"))

(require 'use-package)

(use-package gptel
  :ensure t
  :config (setq gptel-model 'gpt-5.6-sol
		gptel-backend (gptel-make-openai-oauth "ChatGPT")))

(use-package marginalia
  :ensure t
  :init (marginalia-mode 1))
 
(use-package vertico
  :ensure t
  :init (vertico-mode 1))

(use-package magit
  :ensure t)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(scroll-bar-mode nil)
 '(tool-bar-position 'bottom)
 '(tool-bar-style 'text))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

;; Keep auto-save files in user-emacs-directory/auto-save
(defvar auto-save-directory
  (expand-file-name "auto-save/" user-emacs-directory)
  "Directory for Emacs auto-save files.")
(make-directory auto-save-directory t)
(setq auto-save-file-name-transforms
      `((".*" ,auto-save-directory t)))
