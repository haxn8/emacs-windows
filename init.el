;;; init.el --- Windows Emacs config -*- lexical-binding: t; -*-

(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(setq inhibit-startup-message t
      initial-scratch-message ""
      frame-inhibit-implied-resize t)

(require 'package)
(setq package-archives
      '(("gnu"   . "https://elpa.gnu.org/packages/")
        ("melpa" . "https://melpa.org/packages/")))
(package-initialize)

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(eval-when-compile (require 'use-package))
(setq use-package-always-ensure t)

(defun my-c-cpp-style ()
  (setq indent-tabs-mode t
        tab-width 8
        c-basic-offset 8))
(add-hook 'c-mode-hook  #'my-c-cpp-style)
(add-hook 'c++-mode-hook #'my-c-cpp-style)

(use-package go-mode
  :mode "\\.go\\'"
  :hook (go-mode . (lambda ()
                     (setq indent-tabs-mode t
                           tab-width 6
                           standard-indent 6))))

(use-package php-mode  :mode "\\.php\\'")
(use-package rust-mode :mode "\\.rs\\'")

(use-package typescript-mode
  :mode "\\.ts\\'"
  :hook (typescript-mode . (lambda ()
                             nil)))

;; TSX via web-mode (great for JSX/TSX highlighting)
(use-package web-mode
  :mode "\\.tsx\\'"
  :init
  (setq web-mode-content-types-alist '(("tsx" . "\\.tsx\\'"))))

(use-package cc-mode :ensure nil)

(let* ((backup-dir   (expand-file-name "backups/"  user-emacs-directory))
       (autosave-dir (expand-file-name "autosaves/" user-emacs-directory)))
  (make-directory backup-dir t)
  (make-directory autosave-dir t)
  (setq backup-directory-alist `(("." . ,backup-dir))
        backup-by-copying t
        version-control t
        kept-new-versions 6
        kept-old-versions 2
        delete-old-versions t)
  (setq auto-save-file-name-transforms `((".*" ,autosave-dir t))
        auto-save-list-file-prefix (concat autosave-dir ".saves-")
        create-lockfiles nil))

(global-set-key (kbd "C-c e")
                (lambda ()
                  (interactive)
                  (find-file (expand-file-name "init.el" user-emacs-directory))))

(add-hook 'prog-mode-hook
          (lambda ()
            (setq truncate-lines t)
            (setq word-wrap nil)
            (setq display-line-numbers 'relative)))

(use-package naysayer-theme)
(load-theme 'naysayer t)

(electric-pair-mode)

(use-package project
  :ensure nil
  :bind ("C-c p" . project-prefix-map))

(use-package magit
  :bind ("C-x g" . magit-status))

(provide 'init)
;;; init.el ends here
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("09276f492e8e604d9a0821ef82f27ce58b831f90f49f986b4d93a006c12dbcdb"
     default))
 '(package-selected-packages
   '(go-mode magit naysayer-theme php-mode rust-mode typescript-mode
	     web-mode)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
