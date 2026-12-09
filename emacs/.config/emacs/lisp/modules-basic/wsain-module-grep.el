(with-eval-after-load 'grep
  (let ((rg (executable-find "rg")))
    (when rg
      (grep-apply-setting 'grep-command "rg -nH --no-heading --color=always --smart-case -e ")
      ;; rg 的 -H 已保证输出文件名，避免 /dev/null 被当成搜索路径
      (grep-apply-setting 'grep-use-null-device nil))))

(provide 'wsain-module-grep)

