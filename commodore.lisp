;;;; commodore.lisp --- The Commodore 64 and Commodore 128 themes.
;;;; Copyright (C) 2026 Michael A Jones.  GPL-3.0-or-later; see LICENSE.
;;;;
;;;; Palette: the sixteen colours of the machines' video chip, the VIC-II, worked out for this
;;;; package from its signal; the manual's chapter 3 gives the sums. Syntax roles are this
;;;; package's own.

(in-package #:themes)

(eval-when (:compile-toplevel :load-toplevel :execute)
  (defparameter *vic-ii-colours*
    '((black "#000000") (white "#ffffff") (plain-red "#85383d") (cyan "#6ab7b2")
      (purple "#8d3e96") (plain-green "#52a149") (plain-blue "#35339f") (yellow "#cacc60")
      (orange "#8d5329") (plain-brown "#5e4000") (light-red "#b5686c") (dark-grey "#505050")
      (grey "#787878") (light-green "#92e189") (light-blue "#6d6ad7") (light-grey "#9f9f9f"))
    "The sixteen colours of the VIC-II, in the order the machines number them, 0 to 15."))

(define-colour-theme commodore-64
  "Commodore 64: the light blue on blue of its start screen, with reverse video for selections."
  :colours *vic-ii-colours*
  :roles ((ground plain-blue) (ground-dim (mix plain-blue black 0.2)) (active-ground (mix plain-blue black 0.35))
          (current-line (mix plain-blue black 0.2))
          (text light-blue) (text-alt text) (comment light-grey) (divider light-blue)
          (whitespace (mix plain-blue light-blue 0.5))
          (red light-red) (orange orange) (yellow yellow) (green light-green) (blue light-blue)
          (blue-cooler cyan) (blue-warmer light-blue) (magenta purple) (magenta-faint purple) (brown orange)
          (link cyan) (added light-green) (removed light-red)
          (match-ground (mix black purple 0.5)) (error-ground (mix black plain-red 0.6))
          (mode-line-ground light-blue) (mode-line-text black) (mode-line-directory white)
          (mode-line-inactive-ground (mix plain-blue black 0.35)) (mode-line-inactive-text light-blue)
          (selection light-blue) (selection-text black) (selection-secondary light-blue)
          (selection-other-ground (mix plain-blue black 0.5))
          (search-ground yellow) (search-text black) (search-other-ground purple) (highlight-text white)
          (cursor light-blue) (paren-ground (mix plain-blue black 0.5)) (line-number-current white)
          (syn-keyword yellow) (syn-string light-green) (syn-function white) (syn-type cyan)
          (syn-constant light-red) (syn-builtin orange) (syn-variable text) (syn-operator white)
          (syn-punctuation text) (syn-escape yellow) (syn-attribute light-green) (syn-preprocessor purple)
          (syn-macro purple)))

(define-colour-theme commodore-128
  "Commodore 128: the light green on dark grey of its 40-column start screen, with reverse video for selections."
  :colours *vic-ii-colours*
  :roles ((ground dark-grey) (ground-dim (mix dark-grey black 0.2)) (active-ground (mix dark-grey black 0.4))
          (current-line (mix dark-grey black 0.2))
          (text light-green) (text-alt text) (comment light-grey) (divider grey) (whitespace grey)
          (red light-red) (orange orange) (yellow yellow) (green light-green) (blue light-blue)
          (blue-cooler cyan) (blue-warmer light-blue) (magenta purple) (magenta-faint purple) (brown orange)
          (link cyan) (added light-green) (removed light-red)
          (match-ground (mix black purple 0.5)) (error-ground (mix black plain-red 0.6))
          (mode-line-ground light-green) (mode-line-text black) (mode-line-directory plain-blue)
          (mode-line-inactive-ground (mix dark-grey black 0.4)) (mode-line-inactive-text light-green)
          (selection light-green) (selection-text black) (selection-secondary light-green)
          (selection-other-ground (mix dark-grey black 0.5))
          (search-ground yellow) (search-text black) (search-other-ground plain-blue) (highlight-text white)
          (cursor light-green) (paren-ground (mix dark-grey black 0.5)) (line-number-current white)
          (syn-keyword yellow) (syn-string cyan) (syn-function white) (syn-type light-blue)
          (syn-constant light-red) (syn-builtin orange) (syn-variable text) (syn-operator white)
          (syn-punctuation text) (syn-escape yellow) (syn-attribute cyan) (syn-preprocessor purple)
          (syn-macro purple)))
