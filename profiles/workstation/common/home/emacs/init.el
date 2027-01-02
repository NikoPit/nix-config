(exec-path-from-shell-initialize)

(envrc-global-mode 1)
(setq envrc-show-summary-in-minibuffer nil)

(require 'evil)
(setq evil-want-keybinding nil)
(evil-mode 1)
(evil-collection-init)
(setq evil-collection-setup-minibuffer t)

(desktop-save-mode 1)
(setq desktop-save t)

(add-hook 'emacs-lisp-mode-hook #'highlight-defined-mode)
(add-hook 'emacs-lisp-mode-hook #'highlight-quoted-mode)
(add-hook 'prog-mode-hook #'highlight-numbers-mode)

(setq dimmer-fraction 0.35)
(dimmer-mode 1)

;; Scratch
(setq inhibit-startup-screen t)
(setq initial-scratch-message nil)

;; Magit
(setq magit-display-buffer-function #'magit-display-buffer-fullframe-status-v1
      magit-bury-buffer-function #'magit-restore-window-configuration)

;; Keybinds
(evil-set-leader '(normal visual motion) (kbd "SPC"))
(evil-define-key 'normal 'global (kbd "<leader>g") #'magit-status)

;; Misc
(electric-pair-mode 1)
(apheleia-global-mode 1)
(spacious-padding-mode 1)
(scroll-bar-mode -1)
(setq-default mode-line-format nil)
(setq evil-vsplit-window-right t
      evil-split-window-below t)
(add-hook 'prog-mode-hook #'rainbow-delimiters-mode)
(add-hook 'emacs-lisp-mode-hook #'aggressive-indent-mode)
