(defun solve-1 ()
  (let ((file "../input/day-01.txt"))
    (with-temp-buffer
      (insert-file-contents file)
      (cl-loop for char across (buffer-string)
               if (eq char ?()
                      sum 1
                      else sum -1)))))

(defun solve-2 ()
  (let ((file "../input/day-01.txt"))
    (with-temp-buffer
      (insert-file-contents file)
      (cl-loop for char across (buffer-string)
               for n from 1
               if (eq char ?()
                      sum 1 into floor
                      else sum -1 into floor
                      when (= floor -1)
                      return n)))))
