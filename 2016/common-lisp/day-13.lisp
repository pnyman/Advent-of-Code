(ql:quickload :uiop)
(ql:quickload :str)
(ql:quickload :arrow-macros)
(ql:quickload "fset")
(ql:quickload :serapeum)

(defpackage AoC-2016-13
  (:use :cl)
  (:use :arrow-macros))

(in-package :AoC-2016-13)

(defun open-space-p (x y)
  (->> 1362
    (+ (* x x) (* 3 x) (* 2 x y) y (* y y))
    (format nil "~B")
    (count #\1)
    (evenp)))

;; 82 138

(defun solve ()
  (let ((visited (fset:set))
        (q '((1 1 0))) (part1) (part2))
    (loop
     (destructuring-bind (x y steps) (pop q)
       (and (= x 31) (= y 39) (setf part1 steps))
       (and (not part2) (> steps 50) (setf part2 (fset:size visited)))
       (and part1 part2 (return (list part1 part2)))
       (unless (fset:contains? visited (list x y))
         (setf visited (fset:with visited (list x y)))
         (dolist (next `((,(1- x) ,y) (,(1+ x) ,y) (,x ,(1- y)) (,x ,(1+ y))))
           (destructuring-bind (nx ny) next
             (when (and (>= nx 0) (>= ny 0) (open-space-p nx ny)
                        (not (fset:contains? visited next)))
               (setf q (nconc q `((,nx ,ny ,(1+ steps)))))))))))))
