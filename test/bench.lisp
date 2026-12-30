;;;; test/bench.lisp --- The themes package's speed benchmarks, run by Tuatara's speed harness.
;;;; Copyright (C) 2026 Michael A Jones.  GPL-3.0-or-later; see LICENSE.
;;;;
;;;; Run with the package loaded and Tuatara's test system, by the speed
;;;; harness (speed-env.sh TREE REPOSITORY), which gives the SPEED-...
;;;; functions used here. Measured: the package loaded from source and from its
;;;; compiled files; each theme put in force, alone and with the frame after
;;;; it; keys and frames in a highlighted file in each of three themes beside
;;;; Tuatara's own ao-dark; the keys of the theme chooser, each showing a theme;
;;;; the processor at rest. Each figure is a SPEED line beside its budget, with
;;;; OVER past it. The package starts no thread and keeps nothing in the
;;;; background, so there is no key to time beside background work.

(in-package #:tuatara.tests)

(defparameter *themes-bench-root*
  (merge-pathnames "../" (make-pathname :name nil :type nil :defaults *load-truename*))
  "The directory of the themes package.")

(defparameter *themes-bench-file*
  (format nil "~a/themes-bench.lisp" (uiop:getenv "TUATARA_SPEED_WORK"))
  "The highlighted file the benchmarks open: the package's own source, ten times over.")

(defparameter *themes-bench-names*
  '(catppuccin-mocha catppuccin-latte dracula nord one-dark solarized-dark solarized-light
    tokyo-night tokyo-night-light rose-pine rose-pine-dawn everforest-dark everforest-light kanagawa-wave
    ayu-dark ayu-mirage ayu-light commodore-64 commodore-128 amiga-500 amiga-1200 atari-st zx-spectrum
    ibm-3270 dec-vt52 risc-os iroaseta mgem-green-dark mgem-green-light mgem-clay-dark mgem-clay-light
    mgem-mono-dark mgem-mono-light mgem-night-dark mgem-night-light)
  "The themes the package defines.")

(defparameter *themes-bench-compared* '(ao-dark catppuccin-mocha solarized-light)
  "The themes the keys of a frame are timed in: Tuatara's own, then two of the package's.")

(defun themes-bench-write-file ()
  "Write the file the benchmarks open, in the speed harness' work directory."
  (let ((text (uiop:read-file-string (merge-pathnames "themes.lisp" *themes-bench-root*))))
    (with-open-file (out *themes-bench-file* :direction :output :if-exists :supersede :external-format :utf-8)
      (loop repeat 10 do (write-string text out)))))

(defun themes-bench-verdict (figure budget)
  "OVER when FIGURE is past BUDGET, else empty."
  (if (> figure budget) "  OVER" ""))

(defun themes-bench-keys (label box ms-budget &key (kib-budget 64))
  "Print the keys timed in BOX under LABEL: the slowest in MS-BUDGET, KiB a key in KIB-BUDGET, no wait."
  (destructuring-bind (&key max kib waits &allow-other-keys) (speed-summary (car box))
    (speed-report (format nil "themes ~a" label) (car box))
    (format t "~&SPEED   budget: max ~d ms~a, ~d KiB~a, no wait~a~%" ms-budget (themes-bench-verdict max ms-budget)
            kib-budget (themes-bench-verdict kib kib-budget) (if waits "  OVER" ""))))

(defun themes-bench-switch-steps (names apply-box frame-box)
  "RUN-KEYS' steps putting each of NAMES in force on the editor's thread, then painting the frame after it:
the time and garbage of the change alone go on (CAR APPLY-BOX), of the change with its frame on (CAR FRAME-BOX),
both as SPEED-KEY-STEPS' marks."
  (loop for name in names
        append (let ((name name) (t0 0) (b0 0))
                 (list (lambda ()
                         (sb-ext:gc)
                         (setf b0 (tuatara.bench::bytes-consed) t0 (tuatara.bench::monotonic-seconds))
                         (tuatara.display:apply-theme name)
                         (push (list name (speed-ms t0) (round (- (tuatara.bench::bytes-consed) b0) 1024) '() 0)
                               (car apply-box)))
                       :tick
                       (lambda ()
                         (push (list name (speed-ms t0) (round (- (tuatara.bench::bytes-consed) b0) 1024) '() 0)
                               (car frame-box)))))))

(defun themes-bench-slowest (box)
  "The theme name of the slowest mark in BOX and its milliseconds."
  (let ((mark (first (sort (copy-list (car box)) #'> :key #'second))))
    (format nil "~(~a~) ~,1f ms" (first mark) (second mark))))

(defun themes-bench-steps ()
  "The steps of the session (RUN-KEYS), each phase printing its SPEED lines."
  (let ((applied (list nil)) (framed (list nil)) (again (list nil)) (after (list nil))
        (compared (loop for name in *themes-bench-compared* collect (list name (list nil) (list nil))))
        (chooser (list nil)))
    (flet ((work (function) (list function :tick))
           (alternate (n a b) (loop for k below n collect (if (evenp k) a b))))
      (append
       ;; each theme in force, the first time and again, from the theme before it
       (themes-bench-switch-steps (append *themes-bench-names* *themes-bench-names*) applied framed)
       (work (lambda ()
               (setf (car again) (nthcdr 15 (reverse (car applied)))
                     (car applied) (subseq (reverse (car applied)) 0 15)
                     (car framed) (subseq (reverse (car framed)) 0 15))
               (format t "~&SPEED themes ~d themes in all~%" (length *themes-bench-names*))
               (speed-report "themes put in force" (car applied))
               (format t "~&SPEED   budget: max 16 ms~a, 256 KiB~a; slowest ~a~%"
                       (themes-bench-verdict (getf (speed-summary (car applied)) :max) 16)
                       (themes-bench-verdict (getf (speed-summary (car applied)) :kib) 256)
                       (themes-bench-slowest applied))
               (speed-report "themes put in force, with the frame after" (car framed))
               (format t "~&SPEED   budget: max 16 ms~a, 1024 KiB~a; slowest ~a~%"
                       (themes-bench-verdict (getf (speed-summary (car framed)) :max) 16)
                       (themes-bench-verdict (getf (speed-summary (car framed)) :kib) 1024)
                       (themes-bench-slowest framed))
               (speed-report "themes put in force the second time round" (car again))))
       ;; the frame after, then a key and its frame
       (themes-bench-switch-steps '(catppuccin-mocha) (list nil) (list nil))
       (speed-key-steps '("C-n") after)
       (work (lambda () (themes-bench-keys "first key after a theme" after 8)))
       ;; keys and frames in each theme
       (loop for (name keys pages) in compared
             append (let ((name name)) (work (lambda () (tuatara.display:apply-theme name))))
             append (list "M-<" :tick)
             append (speed-key-steps (alternate 40 "C-n" "C-p") keys)
             append (speed-key-steps (alternate 20 "C-v" "M-v") pages))
       (work (lambda ()
               (loop for (name keys pages) in compared
                     do (themes-bench-keys (format nil "keys in ~(~a~) (C-n C-p)" name) keys 8)
                        (themes-bench-keys (format nil "keys in ~(~a~) (C-v M-v)" name) pages 8 :kib-budget 200))))
       ;; the theme chooser: each key shows the theme under it
       (list "M-x l o a d - t h e m e RET" :tick)
       (speed-key-steps (loop repeat 14 collect "C-n") chooser)
       (list "C-g" :tick)
       (work (lambda ()
               (themes-bench-keys "chooser keys (C-n, each showing a theme)" chooser 16 :kib-budget 1024)))
       ;; the processor at rest, a theme in force
       (work (lambda ()
               (sleep 2)
               (multiple-value-bind (rows total) (speed-cpu-at-rest 10)
                 (format t "~&SPEED themes at rest over 10 s: ~,2f % of a processor~a~%" total
                         (themes-bench-verdict total 0))
                 (loop for (name tid percent) in rows repeat 8
                       do (format t "~&SPEED   ~a (~d) ~,2f %~%" name tid percent)))))))))

(let ((*print-right-margin* 100000))
  (speed-load-times "themes" *themes-bench-root*)
  (themes-bench-write-file)
  (run-keys (themes-bench-steps) :file *themes-bench-file* :width 160 :height 50 :keep-history nil))
