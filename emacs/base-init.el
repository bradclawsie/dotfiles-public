;;; init.el -*- lexical-binding: t; -*-

(setq inhibit-startup-screen t)
(setq make-backup-files nil)
(setq ring-bell-function 'ignore)

(blink-cursor-mode -1)
(electric-pair-mode 1)
(global-display-line-numbers-mode 1)

(global-set-key (kbd "C-l") #'goto-line)
(global-set-key (kbd "C-x w") #'kill-region)
