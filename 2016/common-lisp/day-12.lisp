(ql:quickload :uiop)
(ql:quickload :str)
(ql:quickload :arrow-macros)
(ql:quickload :serapeum)

(defpackage AoC-2016-12
  (:use :cl)
  (:use :arrow-macros))

(in-package :AoC-2016-12)

(defun get-input ()
  (-<>> "../input/day-12.txt"
    (uiop:read-file-lines)
    (mapcar #'str:words)
    (loop for line in <>
          collect (mapcar (lambda (x)
                            (if (str:digitp x)
                                (parse-integer x)
                                (read-from-string x)))
                          line))))

(defun perform-instructions (instructions registers pos)
  (if (> pos (1- (length instructions)))
      (gethash 'a registers)
      (let* ((instruction (nth pos instructions))
             (sec (second instruction)))
        (case (first instruction)
          (cpy (setf (gethash (third instruction) registers)
                     (if (numberp sec)
                         sec
                         (gethash sec registers))))
          (inc (incf (gethash sec registers)))
          (dec (decf (gethash sec registers)))
          (jnz (when (or (and (numberp sec)
                              (not (zerop sec)))
                         (not (zerop (gethash sec registers))))
                 (incf pos (1- (third instruction))))))
        (perform-instructions instructions registers (1+ pos)))))

(defun solve-1 (input)
  (let ((registers (serapeum:dict 'a 0 'b 0 'c 0 'd 0)))
    (perform-instructions input registers 0)))

(defun solve-2 (input)
  (let ((registers (serapeum:dict 'a 0 'b 0 'c 1 'd 0)))
    (perform-instructions input registers 0)))
