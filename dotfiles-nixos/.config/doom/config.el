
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


;; Org directory
(setq org-directory "~/org/")

;; Files used by agenda
(setq org-agenda-files
      (directory-files-recursively org-directory "\\.org$"))

;; Default notes file
(setq org-default-notes-file
      (expand-file-name "notes.org" org-directory))

;; TODO states
(setq org-todo-keywords
      '((sequence
         "TODO(t)"
         "IN-PROGRESS(i)"
         "WAITING(w)"
         "|"
         "DONE(d)"
         "CANCELLED(c)")))

;; Capture templates
(setq org-capture-templates
      '(("t" "Task" entry
         (file+headline "~/org/agenda.org" "Inbox")
         "* TODO %?\n  %U\n")

        ("n" "Note" entry
         (file+headline "~/org/notes.org" "Notes")
         "* %?\n  %U\n")

        ("j" "Journal" entry
         (file+datetree "~/org/journal.org")
         "* %U\n%?\n")))

;; Start agenda on Monday
(setq org-agenda-start-on-weekday 1)

;; Save Org buffers automatically
(setq org-clock-persist 'history)
(org-clock-persistence-insinuate)


;; Automatically open supported image files in image mode
(auto-image-file-mode 1)

;; Open PDF links inside Org using pdf-tools
(after! org
  (setf (cdr (assoc "\\.pdf\\'" org-file-apps)) 'emacs))

(use-package! evil-multiedit
  :after evil
  :config
  (evil-multiedit-default-keybinds))

;; Image viewer
(setq image-auto-resize t
      image-auto-resize-on-window-resize 0.5)

(defun my/image-fit-on-open ()
  (when (derived-mode-p 'image-mode)
    (image-transform-fit-both)))

(add-hook 'image-mode-hook #'my/image-fit-on-open)


(after! dired-aux
  (setq dired-guess-shell-alist-user
        '(("\\.\\(mp4\\|mkv\\|avi\\|webm\\|mov\\|flv\\|wmv\\|m4v\\)$"
           "mpv"))))

;; ==========================================
;; Cursor styles for Evil in terminal
;; ==========================================

(after! evil
  (setq evil-normal-state-cursor '(box)
        evil-insert-state-cursor '(bar)
        evil-visual-state-cursor '(hollow)
        evil-replace-state-cursor '(hbar)))

(after! dirvish
  (dirvish-override-dired-mode)

  ;; File listing
  (setq dirvish-attributes
        '(nerd-icons file-size collapse subtree-state))

  ;; Preview support
  (setq dirvish-preview-dispatchers
        '(image gif video audio epub pdf archive))

  ;; Safe deletion
  (setq delete-by-moving-to-trash t))

;; config.el — floating rounded-ish prompt feel for M-x / commands
(after! vertico
  (require 'vertico-posframe)
  (vertico-posframe-mode 1)
  (setq vertico-posframe-parameters
        '((left-fringe . 12)
          (right-fringe . 12)
          (internal-border-width . 2)
          (undecorated . t)))
  ;; Orange border + subtle dark tint matching the screenshot  (setq vertico-posframe-poshandler #'posframe-poshandler-frame-top-center)

  (custom-set-faces!
    '(vertico-posframe-border :background "#ff5a1f")
    '(vertico-posframe :background "#140703" :foreground "#f5ede8")
    '(minibuffer-prompt :foreground "#ff7a3d" :weight bold)))

;; Make `>` feel like the Cmdline prompt in M-x
(setq crm-prompt "› "
      read-extended-command-predicate #'command-completion-default-include-p)

;; ==========================================
;; Identity (optional)
;; ==========================================

;; (setq user-full-name "Your Name"
;;       user-mail-address "your@email.com")

