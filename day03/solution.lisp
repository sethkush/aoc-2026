;;;; Advent of Code 2026, Day 3: Foggy Forest

(defun read-grid (filename)
  (coerce (with-open-file (stream filename)
            (loop for line = (read-line stream nil)
                  while line
                  collect line))
          'vector))

(defun tree-at-p (grid r c)
  (and (< r (length grid))
       (< c (length (aref grid 0)))
       (char= (char (aref grid r) c) #\#)))
