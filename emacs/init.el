;;; init.el --- Rust development environment -*- lexical-binding: t; -*-

;;; Appearance

(menu-bar-mode -1)

(setq inhibit-startup-screen t
      ring-bell-function 'ignore)

(setq-default display-line-numbers-type t)

(global-display-line-numbers-mode 1)
(column-number-mode 1)
(blink-cursor-mode -1)

;;; Editing

(global-set-key (kbd "C-l") #'goto-line)
(global-set-key (kbd "C-x w") #'kill-region)

(setq-default indent-tabs-mode nil)

(setq make-backup-files nil
      auto-save-default nil)

(electric-pair-mode 1)

(add-hook 'text-mode-hook #'visual-line-mode)

;;; Navigation and completion

(fido-vertical-mode 1)

(global-set-key (kbd "C-c p f") #'project-find-file)

;;; Eshell

(setq eshell-prompt-function (lambda () "> ")
      eshell-prompt-regexp "^> "
      eshell-visual-commands nil)

(use-package eat
  :ensure nil
  :commands eat
  :hook (eshell-load . eat-eshell-mode))

(add-hook 'eat-mode-hook (lambda () (display-line-numbers-mode -1)))

;;; Rust

(require 'treesit)

(add-to-list 'auto-mode-alist '("\\.rs\\'" . rust-ts-mode))

(setq major-mode-remap-alist
      '((rust-mode . rust-ts-mode)))

(setq rust-ts-mode-indent-offset 4)

;;; Eglot

;; Use nested Cargo manifests as project roots.
(require 'project)
(add-to-list 'project-vc-extra-root-markers "Cargo.toml")

;; Allow Flymake checks in this local crate.
(add-to-list 'trusted-content "~/repos/")

(use-package eglot
  :ensure nil
  :hook (rust-ts-mode . eglot-ensure)
  :bind (:map eglot-mode-map
              ("C-c r" . eglot-rename)
              ("C-c a" . eglot-code-actions)
              ("C-c f" . eglot-format-buffer))
  :custom
  (eglot-autoshutdown t)
  (eglot-events-buffer-size 0))

(setq-default
 eglot-workspace-configuration
 '(:rust-analyzer
   (:check (:command "clippy"))))

;; Automatically format Rust buffers before saving.
(defun my/rust-format-before-save ()
  (when (eglot-managed-p)
    (eglot-format-buffer)))

(add-hook 'rust-ts-mode-hook
          (lambda ()
            (add-hook 'before-save-hook
                      #'my/rust-format-before-save
                      -10 t)))

;;; Perl
(add-to-list 'major-mode-remap-alist '(perl-mode . cperl-mode))

;;; Markdown

(use-package markdown-mode
  :ensure nil
  :mode ("\\.md\\'" . gfm-mode)
  :hook (markdown-mode . visual-line-mode))

;;; Git

(use-package magit
  :ensure nil
  :bind ("C-x g" . magit-status))

;; Show signature verification status in Magit logs.

(with-eval-after-load 'magit-log
  (require 'cl-lib)
  (let ((defaults (get 'magit-log-mode
                       'magit-log-default-arguments)))
    (put 'magit-log-mode
         'magit-log-default-arguments
         (cl-adjoin "--show-signature" defaults :test #'equal))))

;;; init.el ends here
