;;;; ayu.lisp --- The Ayu themes, dark, mirage and light.
;;;; Copyright (C) 2026 Michael A Jones.  GPL-3.0-or-later; see LICENSE.
;;;;
;;;; Palette: ayu-theme/ayu-colors. Syntax roles as in ayu-theme/vscode-ayu. See NOTICE.
;;;; Ayu publishes its text, selections and line marks as a colour and an opacity over
;;;; the ground: each is a mix here, the opacity its amount.

(in-package #:themes)

(define-colour-theme ayu-dark
  "Ayu Dark: bright orange, yellow, green and blue on a near-black ground."
  :italic-comments t
  :colours ((sunk "#010102") (base "#0d1017") (lift "#10141c") (line "#161a24") (fg "#fcf8ec")
            (ui-fg "#c4d6fe") (ui-selection "#475266") (selection-base "#3388ff") (selection-inactive "#80b5ff")
            (find-match "#4c4126") (accent "#e6b450") (error "#d95757") (gray "#5a6673") (red "#f07178")
            (pink "#f29668") (orange "#ff8f40") (peach "#e6c08a") (yellow "#ffb454") (green "#aad94c")
            (teal "#95e6cb") (indigo "#39bae6") (blue "#59c2ff") (purple "#d2a6ff") (vcs-added "#70bf56")
            (vcs-modified "#73b8ff") (vcs-removed "#f26d78"))
  :roles ((ground lift) (ground-dim base) (active-ground (mix lift ui-selection 0.25)) (current-line line)
          (text (mix lift fg 0.74)) (text-alt text) (comment gray) (divider (mix lift ui-fg 0.26))
          (whitespace (mix lift ui-fg 0.27))
          (red red) (orange orange) (yellow yellow) (green green) (blue blue) (blue-cooler indigo)
          (blue-warmer vcs-modified) (magenta purple) (magenta-faint pink) (brown peach) (link accent)
          (added vcs-added) (removed vcs-removed) (changed vcs-modified) (error-ground (mix lift error 0.25))
          (mode-line-ground sunk) (mode-line-text text) (mode-line-directory accent)
          (mode-line-inactive-ground base) (mode-line-inactive-text (mix base ui-fg 0.42))
          (selection (mix lift selection-base 0.25)) (selection-text text)
          (selection-secondary (mix lift selection-inactive 0.15)) (search-ground find-match) (search-text fg)
          (search-other-ground (mix lift find-match 0.5)) (highlight-text text) (cursor accent)
          (paren-ground (mix lift ui-fg 0.13)) (line-number-current (mix lift ui-fg 0.42))
          (syn-keyword orange) (syn-string green) (syn-function yellow) (syn-type blue) (syn-constant purple)
          (syn-builtin red) (syn-variable text) (syn-property red) (syn-operator pink)
          (syn-punctuation text) (syn-escape teal) (syn-tag indigo) (syn-attribute yellow)
          (syn-parameter purple) (syn-regexp teal) (syn-macro peach)))

(define-colour-theme ayu-mirage
  "Ayu Mirage: the same colours, softer, on a blue-grey ground."
  :italic-comments t
  :colours ((sunk "#181c26") (base "#1f2430") (lift "#242936") (line "#1a1f29") (fg "#fefaec")
            (ui-fg "#d3e3fc") (ui-selection "#637599") (selection-base "#409fff") (find-match "#736950")
            (accent "#ffcc66") (error "#ff6666") (gray "#6e7c8f") (red "#f28779") (pink "#f29e74")
            (orange "#ffa659") (peach "#d9be98") (yellow "#ffcd66") (green "#d5ff80") (teal "#95e6cb")
            (indigo "#5ccfe6") (blue "#73d0ff") (purple "#dfbfff") (vcs-added "#87d96c")
            (vcs-modified "#80bfff") (vcs-removed "#f27983"))
  :roles ((ground lift) (ground-dim base) (active-ground (mix lift ui-selection 0.15)) (current-line line)
          (text (mix lift fg 0.77)) (text-alt text) (comment gray) (divider (mix lift ui-fg 0.23))
          (whitespace (mix lift ui-fg 0.22))
          (red red) (orange orange) (yellow yellow) (green green) (blue blue) (blue-cooler indigo)
          (blue-warmer vcs-modified) (magenta purple) (magenta-faint pink) (brown peach) (link accent)
          (added vcs-added) (removed vcs-removed) (changed vcs-modified) (error-ground (mix lift error 0.25))
          (mode-line-ground sunk) (mode-line-text text) (mode-line-directory accent)
          (mode-line-inactive-ground base) (mode-line-inactive-text (mix base ui-fg 0.45))
          (selection (mix lift selection-base 0.25)) (selection-text text)
          (selection-secondary (mix lift selection-base 0.13)) (search-ground find-match) (search-text fg)
          (search-other-ground (mix lift find-match 0.4)) (highlight-text text) (cursor accent)
          (paren-ground (mix lift ui-fg 0.14)) (line-number-current (mix lift ui-fg 0.45))
          (syn-keyword orange) (syn-string green) (syn-function yellow) (syn-type blue) (syn-constant purple)
          (syn-builtin red) (syn-variable text) (syn-property red) (syn-operator pink)
          (syn-punctuation text) (syn-escape teal) (syn-tag indigo) (syn-attribute yellow)
          (syn-parameter purple) (syn-regexp teal) (syn-macro peach)))

(define-colour-theme ayu-light
  "Ayu Light: the same colours, deeper, on a near-white ground."
  :italic-comments t
  :colours ((sunk "#ebeef0") (base "#f8f9fa") (lift "#fcfcfc") (fg "#020a12") (ui-fg "#021a3c")
            (ui-line "#6b7d8f") (selection-base "#035bd6") (find-match "#ffe294") (accent "#f29718")
            (error "#e65050") (gray "#adaeb1") (red "#f07171") (pink "#f2a191") (orange "#fa8532")
            (peach "#e59645") (yellow "#eba400") (green "#86b300") (teal "#4cbf99") (indigo "#55b4d4")
            (blue "#22a4e6") (purple "#a37acc") (vcs-added "#6cbf43") (vcs-modified "#478acc")
            (vcs-removed "#ff7383"))
  :roles ((ground lift) (ground-dim base) (active-ground (mix lift ui-line 0.14))
          (current-line (mix lift ui-fg 0.05))
          (text (mix lift fg 0.64)) (text-alt text) (comment gray) (divider (mix lift ui-fg 0.18))
          (whitespace (mix lift ui-fg 0.19))
          (red red) (orange orange) (yellow yellow) (green green) (blue blue) (blue-cooler indigo)
          (blue-warmer vcs-modified) (magenta purple) (magenta-faint pink) (brown peach) (link accent)
          (added vcs-added) (removed vcs-removed) (changed vcs-modified) (error-ground (mix lift error 0.25))
          (mode-line-ground sunk) (mode-line-text text) (mode-line-directory accent)
          (mode-line-inactive-ground base) (mode-line-inactive-text (mix base ui-fg 0.48))
          (selection (mix lift selection-base 0.15)) (selection-text text)
          (selection-secondary (mix lift selection-base 0.07)) (search-ground find-match) (search-text fg)
          (search-other-ground (mix lift find-match 0.5)) (highlight-text text) (cursor accent)
          (paren-ground (mix lift ui-fg 0.15)) (line-number-current (mix lift ui-fg 0.38))
          (syn-keyword orange) (syn-string green) (syn-function yellow) (syn-type blue) (syn-constant purple)
          (syn-builtin red) (syn-variable text) (syn-property red) (syn-operator pink)
          (syn-punctuation text) (syn-escape teal) (syn-tag indigo) (syn-attribute yellow)
          (syn-parameter purple) (syn-regexp teal) (syn-macro peach)))
