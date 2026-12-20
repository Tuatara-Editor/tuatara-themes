;;;; sinclair.lisp --- The ZX Spectrum theme.
;;;; Copyright (C) 2026 Michael A Jones.  GPL-3.0-or-later; see LICENSE.
;;;;
;;;; Palette: the fifteen colours of the Spectrum, each gun off, at its normal level or, with BRIGHT, full on;
;;;; the manual's chapter 3 gives the levels. Syntax roles are this package's own.

(in-package #:themes)

(define-colour-theme zx-spectrum
  "ZX Spectrum: the black ink on white paper of its start screen, with reverse video for selections and its
rainbow for the rest."
  :colours ((black "#000000") (plain-blue "#0000d7") (plain-red "#d70000") (plain-magenta "#d700d7")
            (plain-green "#00d700") (plain-cyan "#00d7d7") (plain-yellow "#d7d700") (plain-white "#d7d7d7")
            (bright-blue "#0000ff") (bright-red "#ff0000") (bright-magenta "#ff00ff") (bright-green "#00ff00")
            (bright-cyan "#00ffff") (bright-yellow "#ffff00") (bright-white "#ffffff"))
  :roles ((ground plain-white) (ground-dim (mix plain-white black 0.06)) (active-ground (mix plain-white black 0.12))
          (current-line (mix plain-white bright-white 0.5))
          (text black) (text-alt text) (comment (mix plain-white black 0.5)) (divider black)
          (whitespace (mix plain-white black 0.25))
          (red plain-red) (orange (mix plain-red plain-yellow 0.5)) (yellow plain-yellow) (green plain-green)
          (blue plain-blue) (blue-cooler plain-cyan) (blue-warmer plain-blue) (magenta plain-magenta)
          (magenta-faint plain-magenta) (brown (mix plain-red plain-yellow 0.5))
          (link plain-blue) (added plain-green) (removed plain-red)
          (match-ground (mix plain-white bright-cyan 0.4)) (error-ground (mix plain-white bright-red 0.3))
          (mode-line-ground black) (mode-line-text bright-white) (mode-line-directory bright-yellow)
          (mode-line-inactive-ground (mix plain-white black 0.15)) (mode-line-inactive-text black)
          (selection black) (selection-text plain-white) (selection-secondary plain-blue)
          (selection-other-ground (mix plain-white bright-cyan 0.5))
          (search-ground bright-yellow) (search-text black) (search-other-ground bright-cyan) (highlight-text black)
          (cursor black) (paren-ground bright-cyan) (line-number-current black)
          (syn-keyword plain-blue) (syn-string plain-red) (syn-function plain-magenta) (syn-type plain-green)
          (syn-constant plain-cyan) (syn-builtin plain-magenta) (syn-variable text) (syn-operator text)
          (syn-punctuation text) (syn-escape plain-red) (syn-attribute plain-cyan) (syn-preprocessor plain-yellow)
          (syn-macro plain-yellow)))
