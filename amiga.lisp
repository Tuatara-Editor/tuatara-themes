;;;; amiga.lisp --- The Amiga 500 and Amiga 1200 themes.
;;;; Copyright (C) 2026 Michael A Jones.  GPL-3.0-or-later; see LICENSE.
;;;;
;;;; Palette: the four colours Workbench 1.3 and Workbench 3 set at start, from the twelve-bit values the
;;;; machines' colour registers take; the other colours are this package's own, in the same twelve-bit steps.
;;;; The manual's chapter 3 gives the values. Syntax roles are this package's own.

(in-package #:themes)

(define-colour-theme amiga-500
  "Amiga 500: the white on blue of Workbench 1.3, with orange and black for selections, as the screen inverts
them."
  :colours ((wb-blue "#0055aa") (wb-white "#ffffff") (wb-black "#000022") (wb-orange "#ff8800")
            (light-red "#ff7766") (light-green "#88ee88") (light-yellow "#ffee66") (light-cyan "#77ddff")
            (light-pink "#ffaadd") (light-blue "#aaccff"))
  :roles ((ground wb-blue) (ground-dim (mix wb-blue wb-black 0.2)) (active-ground (mix wb-blue wb-black 0.35))
          (current-line (mix wb-blue wb-black 0.2))
          (text wb-white) (text-alt text) (comment light-blue) (divider wb-white)
          (whitespace (mix wb-blue wb-white 0.3))
          (red light-red) (orange wb-orange) (yellow light-yellow) (green light-green) (blue light-cyan)
          (blue-cooler light-cyan) (blue-warmer light-blue) (magenta light-pink) (magenta-faint light-pink)
          (brown wb-orange) (link light-cyan) (added light-green) (removed light-red)
          (match-ground (mix wb-blue wb-black 0.5)) (error-ground (mix wb-blue light-red 0.35))
          (mode-line-ground wb-white) (mode-line-text wb-blue) (mode-line-directory wb-black)
          (mode-line-inactive-ground (mix wb-blue wb-black 0.35)) (mode-line-inactive-text wb-white)
          (selection wb-orange) (selection-text wb-black) (selection-secondary light-blue)
          (selection-other-ground (mix wb-blue wb-black 0.5))
          (search-ground light-yellow) (search-text wb-black) (search-other-ground (mix wb-blue wb-black 0.5))
          (highlight-text wb-white)
          (cursor wb-orange) (paren-ground (mix wb-blue wb-black 0.5)) (line-number-current wb-orange)
          (syn-keyword wb-orange) (syn-string light-green) (syn-function light-yellow) (syn-type light-cyan)
          (syn-constant light-pink) (syn-builtin light-red) (syn-variable text) (syn-operator wb-white)
          (syn-punctuation text) (syn-escape light-yellow) (syn-attribute light-green) (syn-preprocessor light-pink)
          (syn-macro light-red)))

(define-colour-theme amiga-1200
  "Amiga 1200: the black on grey of Workbench 3, its blue for selections."
  :colours ((wb-grey "#aaaaaa") (wb-black "#000000") (wb-white "#ffffff") (wb-blue "#6688bb")
            (dark-red "#990000") (dark-green "#005500") (dark-yellow "#664400") (dark-cyan "#004466")
            (dark-purple "#660088") (dark-blue "#002288") (dark-grey "#444444"))
  :roles ((ground wb-grey) (ground-dim (mix wb-grey wb-white 0.25)) (active-ground (mix wb-grey wb-white 0.4))
          (current-line (mix wb-grey wb-white 0.2))
          (text wb-black) (text-alt text) (comment dark-grey) (divider wb-black)
          (whitespace (mix wb-grey wb-black 0.2))
          (red dark-red) (orange dark-yellow) (yellow dark-yellow) (green dark-green) (blue dark-blue)
          (blue-cooler dark-cyan) (blue-warmer dark-blue) (magenta dark-purple) (magenta-faint dark-purple)
          (brown dark-yellow) (link dark-blue) (added dark-green) (removed dark-red)
          (match-ground (mix wb-grey wb-blue 0.4)) (error-ground (mix wb-grey dark-red 0.2))
          (mode-line-ground wb-white) (mode-line-text wb-black) (mode-line-directory dark-blue)
          (mode-line-inactive-ground (mix wb-grey wb-white 0.4)) (mode-line-inactive-text wb-black)
          (selection wb-blue) (selection-text wb-black) (selection-secondary (mix wb-grey wb-blue 0.5))
          (selection-other-ground (mix wb-grey wb-white 0.5))
          (search-ground wb-white) (search-text wb-black) (search-other-ground wb-blue) (highlight-text wb-black)
          (cursor wb-black) (paren-ground wb-white) (line-number-current wb-black)
          (syn-keyword dark-blue) (syn-string dark-green) (syn-function wb-black) (syn-type dark-cyan)
          (syn-constant dark-red) (syn-builtin dark-purple) (syn-variable text) (syn-operator dark-grey)
          (syn-punctuation text) (syn-escape dark-yellow) (syn-attribute dark-green) (syn-preprocessor dark-purple)
          (syn-macro dark-purple)))
