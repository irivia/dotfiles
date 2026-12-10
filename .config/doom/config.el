;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-theme 'doom-horizon)
(setq doom-font (font-spec :family "JetBrains Mono" :size 18))
;; Specify both a dark and light theme, like so and Doom will choose which one
;; to load based on your system light/dark setting:
;;
;;   (setq doom-theme '(doom-one   . doom-one-light))   ; (DARK . LIGHT)
;;
;; If you want more pro-active theme switching based on OS light/dark mode, look
;; up the `auto-dark' package.
;;
;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type 'relative)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")

;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `with-eval-after-load' block, otherwise Doom's defaults may override your
;; settings. E.g.
;;
;;   (with-eval-after-load 'PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look them up).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
(defun my/save-and-esc ()
  (interactive)
  (save-buffer)
  (evil-normal-state))

(setq-default tab-width 4
              indent-tabs-mode nil)
(after! evil
  (setq evil-shift-width 4))

(setq c-ts-indent-offset 4)

(setq display-line-numbers-width 4
      display-line-numbers-width-start t
      display-line-numbers-grow-only t)

(map! :ni "C-s" #'my/save-and-esc)
(map! :ni "C-f" #'isearch-forward)
(map! :ni "C-/" #'ghostel-project)
(map! :n "H" #'centaur-tabs-backward)
(map! :n "L" #'centaur-tabs-forward)
(map! :ni "C-h" #'evil-window-left)
(map! :ni "C-l" #'evil-window-right)
(map! :ni "C-j" #'evil-window-down)
(map! :ni "C-k" #'evil-window-up)
(map! :map compilation-mode-map :n "C-j" #'evil-window-down)
(map! :map compilation-mode-map :n "C-k" #'evil-window-up)
(map! :map Man-mode-map :n "C-j" #'evil-window-down)
(map! :map Man-mode-map :n "C-k" #'evil-window-up)

(map! :leader
    (:prefix ("x" . "diagnostics")
        :desc "List Flycheck errors" "x" #'flycheck-list-errors)
    :desc "Project compile" "R" #'project-compile
    :desc "Project re-compile" "r" #'project-recompile)

(after! ghostel
  (add-to-list 'ghostel-keymap-exceptions "C-/")
  (map! :map (ghostel-mode-map ghostel-semi-char-mode-map)
        :ni "C-/" #'previous-buffer))

(setq compile-command "make")
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.
;;
;; 1. Disable LSP sideline code actions, hover info, and modeline code-action counts
;; (after! lsp-ui
;;   (setq lsp-ui-sideline-show-code-actions nil
;;         lsp-ui-sideline-show-hover nil
;;         lsp-ui-doc-enable nil))

;; (after! lsp-mode
;;   (setq lsp-modeline-code-actions-enable nil
;;         lsp-eldoc-enable-hover nil))

;; 2. Disable Eglot code-action indicators and echo-area hover hints (if using +eglot)
(after! eglot
    (setq eglot-code-action-indications nil)
    (setq eglot-ignored-server-capabilities
        '(:semanticTokensProvider)))

;; ==========================================
;; LSP Diagnostics - Neovim-like experience
;; ==========================================
;;
;; Add space between the frame border and fringe
(add-to-list 'default-frame-alist '(internal-border-width . 6))

;; Use Flycheck as the LSP diagnostics provider
(after! lsp-mode
  (setq lsp-diagnostics-provider :flycheck
        lsp-modeline-diagnostics-enable t
        lsp-modeline-diagnostics-scope :workspace)

  (add-hook 'lsp-mode-hook #'flycheck-mode))

;; Larger diagnostic indicators
(after! flycheck
    (setq flycheck-error-list-minimum-level 'warning)
    (setq flycheck-highlighting-mode nil)
    (setq flycheck-indication-mode 'left-fringe))

;; Widen the fringe so diagnostic indicators are more visible
(fringe-mode '(16 . 0))

(setq major-mode-remap-alist
      '((python-mode . python-ts-mode)
        (js-mode . js-ts-mode)
        (typescript-mode . typescript-ts-mode)
        (json-mode . json-ts-mode)
        (css-mode . css-ts-mode)
        (yaml-mode . yaml-ts-mode)
        (bash-mode . bash-ts-mode)
        (c-mode . c-ts-mode)
        (c++-mode . c++-ts-mode)))

(setq font-lock-maximum-decoration 2)
(setq treesit-font-lock-level 2)

(setq eldoc-echo-area-use-multiline-p nil)

;; Disable automatic parenthesis and bracket insertion
(remove-hook 'doom-first-buffer-hook #'smartparens-global-mode)

(after! projectile
  (setq projectile-project-search-path
        '(("~/programming/repos" . 2))))
;; -----------------------------------------------------------------------------
;; remove bold fonts from everywhere
;;;###autoload
(defun custom-func:unannoy-fonts ()
    (interactive)
    (mapc (lambda (face)
            (set-face-attribute face nil
                                :weight 'normal
                                ))
        (face-list)))


(add-hook 'emacs-startup-hook #'custom-func:unannoy-fonts)
(add-hook 'after-load-theme-hook #'custom-func:unannoy-fonts)

  (defvar after-load-theme-hook nil
    "Hook to run after a color theme is loaded with a 'load-theme'")

  (defadvice load-theme (after run-after-load-theme-hook activate)
    "run 'after-load-theme-hook'"
    (run-hooks 'after-load-theme-hook))

(after! evil
  (defvar my/arabic-key-translations
    '(("ذ". "`")
      ("ض". "q")
      ("ص". "w")
      ("ث". "e")
      ("ق". "r")
      ("ف". "t")
      ("غ". "y")
      ("ع". "u")
      ("ه". "i")
      ("خ". "o")
      ("ح". "p")
      ("ج". "[")
      ("د". "]")
      ("ش". "a")
      ("س". "s")
      ("ي". "d")
      ("ب". "f")
      ("ل". "g")
      ("ا". "h")
      ("ت". "j")
      ("ن". "k")
      ("م". "l")
      ("ك". ";")
      ("ط". "'")
      ("ئ". "z")
      ("ء". "x")
      ("ؤ". "c")
      ("ر". "v")
      ("ء". "x")
      ("ﻻ". "b")
      ("ى". "n")
      ("ة". "m")
      ("و". ",")
      ("ز". ".")
      ("ظ". "/")))

  (defun my/enable-arabic-key-translations ()
    (dolist (pair my/arabic-key-translations)
      (define-key key-translation-map
        (kbd (car pair))
        (kbd (cdr pair))))

    ;; Add any other activation logic here
    )

  (defun my/disable-arabic-key-translations ()
    (dolist (pair my/arabic-key-translations)
      (define-key key-translation-map
        (kbd (car pair))
        nil)))

  (add-hook 'evil-normal-state-entry-hook
            #'my/enable-arabic-key-translations)

  (add-hook 'evil-visual-state-entry-hook
            #'my/enable-arabic-key-translations)

  (add-hook 'evil-insert-state-entry-hook
            #'my/disable-arabic-key-translations)

  (add-hook 'evil-replace-state-entry-hook
            #'my/disable-arabic-key-translations)

  (add-hook 'evil-emacs-state-entry-hook
            #'my/disable-arabic-key-translations))


(after! cc-mode
  (defun my-disable-c-auto-formatting ()
    ;; Disable automatic indentation on newline
    (electric-indent-local-mode -1)

    ;; Disable automatic brace and statement layout
    (electric-layout-local-mode -1)

    ;; Disable automatic newline insertion
    (c-toggle-auto-newline -1)

    ;; Disable whitespace cleanup
    (when (bound-and-true-p ws-butler-mode)
      (ws-butler-mode -1))

    ;; Disable automatic formatting on save
    (remove-hook 'before-save-hook #'apheleia-format-buffer t)
    (remove-hook 'before-save-hook #'format-all-buffer t)
    (remove-hook 'before-save-hook #'lsp-format-buffer t))

  (add-hook 'c-mode-common-hook #'my-disable-c-auto-formatting))
