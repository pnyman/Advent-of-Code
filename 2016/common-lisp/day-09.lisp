(ql:quickload :uiop)
(ql:quickload :str)
(ql:quickload :arrow-macros)
(ql:quickload :cl-ppcre)

(defpackage AoC-2016-09
  (:use :cl)
  (:use :arrow-macros))

(in-package :AoC-2016-09)

(defun get-input ()
  (->> "../input/day-09.txt"
    (uiop:read-file-line)))

(defun solve (input &optional (result 0))
  (if (or (str:emptyp input)
          (not (cl-ppcre:scan "\\(\\d+x\\d+\\)" input)))
      (+ result (length input))
      (let* ((vals (multiple-value-list
                    (cl-ppcre:scan "\\(\\d+x\\d+\\)" input)))
             (start (first vals))
             (end (second vals))
             (marker (-<> (subseq input start end)
                       (str:remove-punctuation)
                       (str:split "x" <>)
                       (mapcar #'parse-integer <>)))
             (nof-chars (first marker))
             (times (second marker))
             (head (subseq input 0 start))
             (repeat (subseq input end (+ end nof-chars)))
             (tail (subseq input (+ end nof-chars))))
        (solve tail (+ result (length head) (* times (length repeat)))))))
