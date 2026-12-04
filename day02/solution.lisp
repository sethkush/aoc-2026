;;;; Advent of Code 2026, Day 2: Fulminating Farmland

(defun step-distance (current target)
  (let ((dist (mod (- (position target "roygbv")
                      (position current "roygbv"))
                   6)))
    (if (= dist 0) 6 dist)))

(defun total-distance (program)
  (loop with current = #\r
        for c across program
        sum (step-distance current c)
        do (setf current c)))


;;; Part 2: greedy order is each colour, then the one just behind it.
(defun rearrange (program)
  (sort (copy-seq program)
        #'<
        :key (lambda (c) (position c "rvbgyo"))))

(defun solve (filename prepare)
  (with-open-file (stream filename)
    (total-distance (funcall prepare (read-line stream nil)))))

;;; Part 1: (solve "day02/input.txt" #'identity)
;;; Part 2: (solve "day02/input.txt" #'rearrange)
