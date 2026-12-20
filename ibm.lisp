;;;; ibm.lisp --- The IBM 3270 theme.
;;;; Copyright (C) 2026 Michael A Jones.  GPL-3.0-or-later; see LICENSE.
;;;;
;;;; Palette: the seven colours the 3270 data stream names, as the 3279 colour display drew them, each gun of
;;;; its tube full on or off; the manual's chapter 3 says more. Syntax roles are this package's own.

(in-package #:themes)

(define-colour-theme ibm-3270
  "IBM 3270: the green on black of the 3279 display, protected fields in blue and white, with reverse video for
selections."
  :colours ((black "#000000") (plain-blue "#0000ff") (plain-red "#ff0000") (pink "#ff00ff")
            (plain-green "#00ff00") (turquoise "#00ffff") (plain-yellow "#ffff00") (neutral "#ffffff"))
  :roles ((ground black) (ground-dim (mix black plain-blue 0.08)) (active-ground (mix black plain-blue 0.15))
          (current-line (mix black plain-green 0.08))
          (text plain-green) (text-alt text) (comment (mix plain-blue neutral 0.35)) (divider plain-blue)
          (whitespace (mix black plain-green 0.3))
          (red plain-red) (orange (mix plain-red plain-yellow 0.5)) (yellow plain-yellow) (green plain-green)
          (blue (mix plain-blue neutral 0.35)) (blue-cooler turquoise) (blue-warmer (mix plain-blue neutral 0.35))
          (magenta pink) (magenta-faint pink) (brown (mix plain-red plain-yellow 0.5))
          (link turquoise) (added plain-green) (removed plain-red)
          (match-ground (mix black pink 0.3)) (error-ground (mix black plain-red 0.35))
          (mode-line-ground (mix black plain-blue 0.55)) (mode-line-text neutral) (mode-line-directory turquoise)
          (mode-line-inactive-ground (mix black plain-blue 0.2)) (mode-line-inactive-text plain-green)
          (selection plain-green) (selection-text black) (selection-secondary turquoise)
          (selection-other-ground (mix black plain-green 0.3))
          (search-ground plain-yellow) (search-text black) (search-other-ground (mix black plain-blue 0.55))
          (highlight-text neutral)
          (cursor plain-green) (paren-ground (mix black plain-blue 0.45)) (line-number-current neutral)
          (syn-keyword neutral) (syn-string turquoise) (syn-function plain-yellow) (syn-type pink)
          (syn-constant plain-red) (syn-builtin pink) (syn-variable text) (syn-operator neutral)
          (syn-punctuation text) (syn-escape plain-yellow) (syn-attribute turquoise) (syn-preprocessor plain-red)
          (syn-macro plain-red)))
