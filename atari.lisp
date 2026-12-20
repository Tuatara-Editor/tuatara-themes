;;;; atari.lisp --- The Atari ST theme.
;;;; Copyright (C) 2026 Michael A Jones.  GPL-3.0-or-later; see LICENSE.
;;;;
;;;; Palette: the sixteen colours the ST's desktop sets at start, from the three-bit levels its colour registers
;;;; take; the manual's chapter 3 gives the values. Syntax roles are this package's own.

(in-package #:themes)

(define-colour-theme atari-st
  "Atari ST: the black on white windows of its desktop, the green desktop in the mode line, with reverse video for
selections."
  :colours ((white "#ffffff") (plain-red "#ff0000") (plain-green "#00ff00") (plain-yellow "#ffff00")
            (plain-blue "#0000ff") (plain-magenta "#ff00ff") (cyan "#00ffff") (light-grey "#b6b6b6")
            (dark-grey "#6d6d6d") (light-red "#ff6d6d") (light-green "#6dff6d") (light-yellow "#ffff6d")
            (light-blue "#6d6dff") (light-magenta "#ff6dff") (light-cyan "#6dffff") (black "#000000"))
  :roles ((ground white) (ground-dim (mix white light-grey 0.25)) (active-ground (mix white light-grey 0.4))
          (current-line (mix white light-grey 0.25))
          (text black) (text-alt text) (comment dark-grey) (divider black) (whitespace light-grey)
          (red plain-red) (orange (mix plain-red plain-yellow 0.4)) (yellow plain-yellow) (green plain-green)
          (blue plain-blue) (blue-cooler cyan) (blue-warmer plain-blue) (magenta plain-magenta)
          (magenta-faint plain-magenta) (brown (mix plain-red black 0.4))
          (link plain-blue) (added plain-green) (removed plain-red)
          (match-ground (mix white light-cyan 0.5)) (error-ground (mix white light-red 0.4))
          (mode-line-ground plain-green) (mode-line-text black) (mode-line-directory black)
          (mode-line-inactive-ground light-grey) (mode-line-inactive-text black)
          (selection black) (selection-text white) (selection-secondary dark-grey)
          (selection-other-ground (mix white light-cyan 0.5))
          (search-ground plain-yellow) (search-text black) (search-other-ground light-green) (highlight-text black)
          (cursor black) (paren-ground light-grey) (line-number-current black)
          (syn-keyword plain-blue) (syn-string plain-red) (syn-function plain-magenta) (syn-type plain-green)
          (syn-constant light-blue) (syn-builtin plain-magenta) (syn-variable text) (syn-operator text)
          (syn-punctuation text) (syn-escape plain-red) (syn-attribute cyan) (syn-preprocessor dark-grey)
          (syn-macro dark-grey)))
