;;;; mgem.lisp --- The mgem themes, green, clay, mono and night, each light and dark.
;;;; Copyright (C) 2026 Michael A Jones.  GPL-3.0-or-later; see LICENSE.
;;;;
;;;; Palettes: the mgem desktop's four colour schemes, by the author of this package. The grounds,
;;;; neutrals and syntax roles are those of Tuatara's ao-dark and ao-light. The desktop's own
;;;; colour is in the mode line and gives the tint of the current line and the completions.

(in-package #:themes)

(eval-when (:compile-toplevel :load-toplevel :execute)
  (defparameter *mgem-neutrals*
    '(:light ((paper "#ffffff") (paper-dim "#fafafa") (ink "#222222") (ink-strong "#424242") (black "#000000")
              (white "#ffffff") (dim "#5d5d5d") (rule "#8e8e8e") (blank "#c1c1c1") (amber "#ffd666"))
      :dark ((paper "#080d15") (paper-dim "#0d1526") (ink "#dadada") (ink-strong "#f3f4f6") (black "#000000")
             (white "#ffffff") (dim "#838a97") (rule "#838a97") (dark-red "#540b0c")))
    "The colours the mgem themes of a style share, taken from ao-light and ao-dark.")

  (defparameter *mgem-palettes*
    '((mgem-green-light
       (desk "#4fc36b") (desk-ink "#000000") (frame "#ff5a1f") (strong "#14602a") (tint "#1f7a35") (soft "#2b7d5a")
       (todo-hue "#a85f00") (red "#c5210f") (orange "#a85f00") (yellow "#946c00") (green "#1f7a35") (sky "#0a7ab3")
       (azure "#0a66c2") (crystal "#0a4fa8") (purple "#7d2ae8") (violet "#7533bd") (brown "#906c48") (grey "#6a7282"))
      (mgem-green-dark
       (desk "#1f4a2c") (desk-ink "#f3f4f6") (frame "#ff7a45") (strong "#a5e5b4") (tint "#5fc97a") (soft "#7fd3b0")
       (todo-hue "#ff9000") (red "#fa7970") (orange "#ff9000") (yellow "#ffba00") (green "#5fc97a") (sky "#45b1e8")
       (azure "#6eb0ff") (crystal "#99c7ff") (purple "#d2a8ff") (violet "#7533bd") (brown "#b8946e") (grey "#838a97"))
      (mgem-clay-light
       (desk "#d0714c") (desk-ink "#2b1d16") (frame "#0f6e78") (strong "#8a3a1c") (tint "#a84f2a") (soft "#94602f")
       (todo-hue "#44752f") (red "#b9381f") (orange "#9b6025") (yellow "#8d6826") (green "#44752f") (sky "#3f71a6")
       (azure "#4262b7") (crystal "#374c9c") (purple "#8b35c8") (violet "#7f38a4") (brown "#87694d") (grey "#6b6d7a")
       (ink "#2b1d16"))
      (mgem-clay-dark
       (desk "#5a2e1e") (desk-ink "#f2e6d6") (frame "#3fb0bc") (strong "#f3b594") (tint "#e08a60") (soft "#d9a679")
       (todo-hue "#83c273") (red "#ef8374") (orange "#f5963f") (yellow "#fabb49") (green "#83c273") (sky "#4cb4d6")
       (azure "#8aabf5") (crystal "#abc3f8") (purple "#dba8ec") (violet "#7f38a4") (brown "#b49576") (grey "#868995")
       (ink "#f2e6d6"))
      (mgem-mono-light
       (desk "#b9bcc0") (desk-ink "#000000") (frame "#2f6bff") (strong "#303236") (tint "#4d5157") (soft "#64686e")
       (todo-hue "#45734b") (red "#a64d40") (orange "#956943") (yellow "#877043") (green "#45734b") (sky "#48789a")
       (azure "#3e699f") (crystal "#315487") (purple "#7352b7") (violet "#6b4c99") (brown "#85705b") (grey "#6d727c"))
      (mgem-mono-dark
       (desk "#303236") (desk-ink "#e8e8e8") (frame "#5b8cff") (strong "#f3f4f6") (tint "#c4c7cb") (soft "#a3a7ad")
       (todo-hue "#85bf91") (red "#dc8e87") (orange "#e2a068") (yellow "#e9c178") (green "#85bf91") (sky "#75adce")
       (azure "#8ab0df") (crystal "#abc6e8") (purple "#cab2e6") (violet "#6b4c99") (brown "#ad9781") (grey "#868a92"))
      (mgem-night-light
       (desk "#8fa5b3") (desk-ink "#0b0d10") (frame "#1f8f50") (strong "#2f4a5a") (tint "#46606f") (soft "#3f6f7f")
       (todo-hue "#347740") (red "#b73a2b") (orange "#9f642a") (yellow "#886a29") (green "#347740") (sky "#2f74a1")
       (azure "#2968b2") (crystal "#205299") (purple "#7841d2") (violet "#7041ad") (brown "#856a4e") (grey "#676d7a"))
      (mgem-night-dark
       (desk "#23303a") (desk-ink "#e4e8ea") (frame "#5fe08a") (strong "#c3d4df") (tint "#9db4c2") (soft "#8fc0c8")
       (todo-hue "#72c584") (red "#ed837a") (orange "#f29844") (yellow "#f5be4f") (green "#72c584") (sky "#5eafdc")
       (azure "#7bb0f1") (crystal "#a1c7f5") (purple "#ceadf4") (violet "#7041ad") (brown "#b39677") (grey "#848a95")))
    "Each mgem theme's own colours, (NAME (COLOUR \"#rrggbb\") ...). From the desktop: desk, the colour behind its
windows, desk-ink, the text on it, frame, the border of the window in focus, and the hues of its text. Then
strong, tint and soft, shades of the desk that read as text, for headings and prompts, and todo-hue, the colour of
an Org TODO, one the headings do not have. A colour named here goes before the neutral of that name.")

  (defparameter *mgem-roles*
    '((ground paper) (ground-dim paper-dim) (text ink) (text-alt ink-strong) (text-dim dim) (comment grey)
      (divider rule) (red red) (orange orange) (yellow yellow) (green green) (blue sky)
      (blue-cooler crystal) (blue-warmer azure) (magenta purple) (brown brown) (link crystal)
      (mode-line-ground desk) (mode-line-text desk-ink)
      (selection violet) (selection-text white) (selection-secondary (mix violet black 0.35))
      (cursor frame) (heading-1 strong) (heading-2 tint) (heading-3 soft) (todo todo-hue)
      (syn-keyword red) (syn-string sky) (syn-function purple) (syn-type text) (syn-constant sky)
      (syn-builtin green) (syn-variable orange) (syn-property green) (syn-operator text)
      (syn-escape yellow) (syn-tag green) (syn-attribute yellow) (syn-parameter yellow)
      (syn-preprocessor text) (syn-constructor orange) (syn-regexp yellow) (syn-macro green)
      (syn-namespace text))
    "The roles every mgem theme gives alike.")

  (defparameter *mgem-style-roles*
    '(:light ((code ink) (quote-text black) (whitespace blank)
              (active-ground (mix paper desk 0.35)) (current-line (mix paper desk 0.22))
              (completion-ground (mix paper desk 0.3)) (search-other-ground (mix paper desk 0.4))
              (search-ground amber) (search-text ink) (match-ground (mix paper purple 0.12))
              (selection-other-ground (mix paper violet 0.16)) (paren-ground paper)
              (mode-line-directory (mix desk black 0.6))
              (mode-line-inactive-ground (mix paper desk 0.35)) (mode-line-inactive-text dim))
      :dark ((code ink-strong) (quote-text ink-strong) (whitespace (mix paper desk 0.9))
             (active-ground (mix paper desk 0.8)) (current-line (mix paper desk 0.5))
             (completion-ground desk) (search-other-ground desk) (highlight-text ink-strong)
             (search-ground yellow) (search-text paper) (error-ground dark-red) (paren-ground black)
             (mode-line-directory strong)
             (mode-line-inactive-ground black) (mode-line-inactive-text ink-strong)))
    "The roles the mgem themes of a style give alike.")

  (defparameter *mgem-faces*
    '((:punctuation.bracket :fg orange) (:punctuation.special :fg yellow) (:keyword.operator :fg blue)
      (:keyword.storage.modifier :fg green) (:function.method :fg green) (:function.special :fg yellow)
      (:minibuffer-prompt :fg heading-2) (:completion-group-title :fg heading-2) (:popup-annotation :fg heading-2)
      (:list-name :fg heading-2) (:header-line :fg heading-2) (:heading :fg heading-1)
      (:markup.heading.1 :fg heading-1) (:markup.heading.2 :fg heading-2) (:markup.heading.3 :fg heading-3)
      (:markup.heading.4 :fg heading-1) (:markup.heading.5 :fg heading-2) (:markup.heading.6 :fg heading-3)
      (:org-level-1 :fg heading-1) (:org-level-2 :fg heading-2) (:org-level-3 :fg heading-3)
      (:org-level-4 :fg heading-1) (:org-level-5 :fg heading-2) (:org-level-6 :fg heading-3)
      (:org-level-7 :fg heading-1) (:org-todo :fg todo)
      (:org-agenda-structure :fg heading-2) (:org-agenda-date :fg heading-1) (:org-agenda-date-today :fg heading-1)
      (:calendar-weekday-header :fg heading-2) (:calendar-today :bg heading-2))
    "The syntax faces ao-dark colours apart from their kind, and the faces of the interface that are blue in the
Ao themes and take the desktop's colour here."))

(defmacro define-mgem-theme (name style doc)
  "Define the theme NAME of *MGEM-PALETTES*, described by DOC, with the neutrals and roles of STYLE, :light or :dark."
  `(define-colour-theme ,name ,doc
     :colours ,(append (rest (assoc name *mgem-palettes*)) (getf *mgem-neutrals* style))
     :roles ,(append (getf *mgem-style-roles* style) *mgem-roles*)
     :faces ,*mgem-faces*))

(define-mgem-theme mgem-green-light :light
  "mgem green, light: Ao on white with a leaf-green mode line, green headings and an orange cursor.")

(define-mgem-theme mgem-green-dark :dark
  "mgem green, dark: Ao on deep navy with a forest-green mode line, green headings and an orange cursor.")

(define-mgem-theme mgem-clay-light :light
  "mgem clay, light: Ao on white with a terracotta mode line, rust headings and a teal cursor.")

(define-mgem-theme mgem-clay-dark :dark
  "mgem clay, dark: Ao on deep navy with a burnt-clay mode line, terracotta headings and a teal cursor.")

(define-mgem-theme mgem-mono-light :light
  "mgem mono, light: Ao on white in muted colours with a grey mode line, grey headings and a blue cursor.")

(define-mgem-theme mgem-mono-dark :dark
  "mgem mono, dark: Ao on deep navy in muted colours with a grey mode line, grey headings and a blue cursor.")

(define-mgem-theme mgem-night-light :light
  "mgem night, light: Ao on white with a slate-blue mode line, slate headings and a green cursor.")

(define-mgem-theme mgem-night-dark :dark
  "mgem night, dark: Ao on deep navy with a dark slate mode line, slate headings and a green cursor.")
