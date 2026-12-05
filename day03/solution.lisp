;;;; Advent of Code 2026, Day 3: Foggy Forest

(defun read-grid (filename)
  (coerce (with-open-file (stream filename)
            (loop for line = (read-line stream nil)
                  while line
                  collect line))
          'vector))
