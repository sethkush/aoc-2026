;;;; Advent of Code 2026, Day 4: Perilous Pier

(defun compatible-p (a b)
  (or (char= a b)
      (char= a #\?)
      (char= b #\?)))
