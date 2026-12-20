;;;; acorn.lisp --- The RISC OS theme.
;;;; Copyright (C) 2026 Michael A Jones.  GPL-3.0-or-later; see LICENSE.
;;;;
;;;; Palette: the sixteen standard colours of the RISC OS desktop, seven greys and nine colours, as it sets them
;;;; at start; the manual's chapter 3 gives the values. Syntax roles are this package's own.

(in-package #:themes)

(define-colour-theme risc-os
  "RISC OS: the black on white of an Edit window, the cream title bar of the window with the caret in the mode
line, and light blue for selections."
  :colours ((white "#ffffff") (grey-1 "#dddddd") (grey-2 "#bbbbbb") (grey-3 "#999999") (grey-4 "#777777")
            (grey-5 "#555555") (grey-6 "#333333") (black "#000000") (dark-blue "#004499") (plain-yellow "#eeee00")
            (plain-green "#00cc00") (plain-red "#dd0000") (cream "#eeeebb") (dark-green "#558800")
            (plain-orange "#ffbb00") (light-blue "#00bbff"))
  :roles ((ground white) (ground-dim (mix white grey-1 0.4)) (active-ground grey-1)
          (current-line (mix white cream 0.5))
          (text black) (text-alt text) (comment grey-4) (divider grey-3) (whitespace grey-2)
          (red plain-red) (orange plain-orange) (yellow plain-yellow) (green dark-green) (blue dark-blue)
          (blue-cooler light-blue) (blue-warmer dark-blue) (magenta (mix plain-red dark-blue 0.5))
          (magenta-faint (mix plain-red dark-blue 0.5)) (brown (mix plain-orange black 0.4))
          (link dark-blue) (added plain-green) (removed plain-red)
          (match-ground (mix white light-blue 0.25)) (error-ground (mix white plain-red 0.2))
          (mode-line-ground cream) (mode-line-text black) (mode-line-directory dark-blue)
          (mode-line-inactive-ground grey-1) (mode-line-inactive-text black)
          (selection light-blue) (selection-text black) (selection-secondary (mix white light-blue 0.5))
          (selection-other-ground (mix white light-blue 0.25))
          (search-ground plain-yellow) (search-text black) (search-other-ground cream) (highlight-text black)
          (cursor plain-red) (paren-ground grey-1) (line-number-current black)
          (syn-keyword dark-blue) (syn-string dark-green) (syn-function plain-red) (syn-type light-blue)
          (syn-constant plain-orange) (syn-builtin (mix plain-red dark-blue 0.5)) (syn-variable text)
          (syn-operator grey-5) (syn-punctuation text) (syn-escape plain-orange) (syn-attribute dark-green)
          (syn-preprocessor grey-5) (syn-macro (mix plain-red dark-blue 0.5))))
