
;;; config.el -*- lexical-binding: t; -*-

;; ==========================================
;; Shell
;; ==========================================
;; Bash for Emacs subprocesses
(setq shell-file-name (executable-find "bash"))

;; Fish for interactive terminals
(setq vterm-shell (executable-find "fish"))
(setq explicit-shell-file-name (executable-find "fish"))
;; ==========================================
;; Appearance
;; ==========================================
(load-theme 'noctalia t)

(setq doom-font
      (font-spec :family "JetBrainsMono Nerd Font Mono"
                 :size 16))

(setq doom-variable-pitch-font
      (font-spec :family "Noto Sans"
                 :size 16))

(setq display-line-numbers-type 'relative)

;; Clean interface
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

;; Smooth scrolling
(pixel-scroll-precision-mode 1)

;; Window transparency
(add-to-list 'default-frame-alist
             '(alpha-background . 78))

;; Modeline
(setq doom-modeline-height 30
      doom-modeline-bar-width 4
      doom-modeline-buffer-file-name-style 'truncate-upto-project
      doom-modeline-major-mode-icon t
      doom-modeline-buffer-state-icon t
      doom-modeline-buffer-modification-icon t
      doom-modeline-time t
      doom-modeline-env-version t)

;; Editing
(setq
  tab-width 4
  indent-tabs-mode nil
  confirm-kill-emacs nil
  scroll-margin 5
  scroll-conservatively 101)

;; Highlight current line
(global-hl-line-mode 1)

;; Show matching parentheses
(show-paren-mode 1)

;; Remember cursor position
(save-place-mode 1)

;; Remember recently opened files
(recentf-mode 1)

;; Auto-save
(auto-save-visited-mode 1)

;; ==========================================
;; Org Mode
;; ==========================================

(setq org-directory "~/org/")

;; ==========================================
;; Identity (optional)
;; ==========================================

;; (setq user-full-name "Your Name"
;;       user-mail-address "your@email.com")

