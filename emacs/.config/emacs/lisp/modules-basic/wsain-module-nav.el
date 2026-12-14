(straight-use-package 'nerd-icons)

(straight-use-package 'nerd-icons-dired)
(with-eval-after-load 'nerd-icons-dired-autoloads
 (setq neo-show-hidden-file t)
 (add-hook 'dired-mode-hook 'nerd-icons-dired-mode))
(with-eval-after-load 'dired
  (keymap-set dired-mode-map "-" #'dired-up-directory))

;; use treemacs-add-and-display-current-project-exclusively
(straight-use-package 'treemacs)
(with-eval-after-load 'treemacs
  (define-key treemacs-mode-map (kbd "j") 'treemacs-next-line)
  (define-key treemacs-mode-map (kbd "k") 'treemacs-previous-line))
(global-set-key (kbd "M-0") #'treemacs-select-window)

(straight-use-package 'zoxide)

(straight-use-package 'ace-window)
(global-set-key (kbd "M-o") 'ace-window)
(setq aw-keys '(?a ?s ?d ?f ?g ?h ?j ?k ?l))
(setq aw-scope 'frame)

(provide 'wsain-module-nav)

