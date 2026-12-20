;;;; dec.lisp --- The DEC VT52 theme.
;;;; Copyright (C) 2026 Michael A Jones.  GPL-3.0-or-later; see LICENSE.
;;;;
;;;; Palette: the bluish white of the terminal's phosphor and its dimmer shades, this package's own; the VT52
;;;; drew one colour at one brightness. Syntax roles are this package's own.

(in-package #:themes)

(define-colour-theme dec-vt52
  "DEC VT52: white phosphor on black, one colour in shades of brightness, with reverse video for selections."
  :colours ((black "#000000") (phosphor "#e4ecff"))
  :roles ((ground black) (ground-dim (mix black phosphor 0.06)) (active-ground (mix black phosphor 0.12))
          (current-line (mix black phosphor 0.08))
          (text (mix black phosphor 0.85)) (text-alt text) (comment (mix black phosphor 0.45))
          (divider (mix black phosphor 0.45)) (whitespace (mix black phosphor 0.25))
          (red phosphor) (orange phosphor) (yellow phosphor) (green (mix black phosphor 0.65))
          (blue (mix black phosphor 0.65)) (magenta (mix black phosphor 0.65)) (brown (mix black phosphor 0.55))
          (link phosphor) (added phosphor) (removed (mix black phosphor 0.55))
          (match-ground (mix black phosphor 0.2)) (error-ground (mix black phosphor 0.25))
          (mode-line-ground phosphor) (mode-line-text black) (mode-line-directory black)
          (mode-line-inactive-ground (mix black phosphor 0.2)) (mode-line-inactive-text (mix black phosphor 0.85))
          (selection (mix black phosphor 0.85)) (selection-text black) (selection-secondary (mix black phosphor 0.6))
          (selection-other-ground (mix black phosphor 0.3))
          (search-ground phosphor) (search-text black) (search-other-ground (mix black phosphor 0.3))
          (highlight-text phosphor)
          (cursor phosphor) (paren-ground (mix black phosphor 0.3)) (line-number-current phosphor)
          (syn-keyword phosphor) (syn-string (mix black phosphor 0.65)) (syn-function phosphor)
          (syn-type (mix black phosphor 0.75)) (syn-constant (mix black phosphor 0.65))
          (syn-builtin (mix black phosphor 0.75)) (syn-variable text) (syn-operator text) (syn-punctuation text)
          (syn-escape phosphor) (syn-attribute (mix black phosphor 0.65)) (syn-preprocessor (mix black phosphor 0.55))
          (syn-macro (mix black phosphor 0.55))))
