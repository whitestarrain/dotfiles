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
(setq aw-scope 'frame)
;; aw-keys 只接受单个字符，直接放 M-j 会报错；标签用右手位字符，
;; 显示成 M-j 的样子，并把按下的 M-组合键翻译回对应字符
(setq aw-keys '(?j ?k ?l ?u ?i ?o ?p ?m ?n))
(defun wsain-aw-translate-char (char)
  "把 M-组合键翻译成 `aw-keys' 里对应的字符。"
  (cond
   ((and (integerp char) (>= char #x8000000))
    (let ((base (logand char (1- #x8000000))))
      (if (memq base aw-keys) base char)))
   ((eq char ?\e) ?\C-g)
   (t char)))
(setq aw-translate-char-function #'wsain-aw-translate-char)
;; read-key 只取 key-sequence 的第一个事件，ESC 前缀会把紧跟的键吃掉
;; （只返回 ESC 并丢弃后面的键），这里用 read-event 自己拼 ESC+键 -> M-键
(defun wsain-aw-read-key (&optional _prompt _disable-fallbacks)
  (let* ((overriding-terminal-local-map nil)
         (event (read-event)))
    (if (and (integerp event) (= event ?\e))
        (let ((next (read-event nil nil 0.8)))
          (cond
           ((null next) ?\C-g)
           ((integerp next) (logior next #x8000000))
           (t next)))
      event)))
(defvar wsain-aw--reading nil)
(defun wsain-aw-read-key-advice (orig &optional prompt disable-fallbacks)
  (if wsain-aw--reading
      (wsain-aw-read-key)
    (funcall orig prompt disable-fallbacks)))
(advice-add 'read-key :around #'wsain-aw-read-key-advice)
(defun wsain-aw-select-advice (orig &rest args)
  (let ((wsain-aw--reading t))
    (apply orig args)))
(advice-add 'aw-select :around #'wsain-aw-select-advice)
(defun wsain-aw-overlay-str (orig wnd pos path)
  (concat "M-" (funcall orig wnd pos path)))
(advice-add 'aw--overlay-str :around #'wsain-aw-overlay-str)

(provide 'wsain-module-nav)


