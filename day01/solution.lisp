;;;; Advent of Code 2026, Day 1: Dusty Shed

(defun read-numbers (filename)
  (with-open-file (stream filename)
    (loop for line = (read-line stream nil)
          while line
          collect (parse-integer line))))
