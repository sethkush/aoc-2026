;;;; Advent of Code 2026, Day 1: Dusty Shed

(defun read-numbers (filename)
  (with-open-file (stream filename)
    (loop for line = (read-line stream nil)
          while line
          collect (parse-integer line))))

(defun count-occurrences (numbers)
  (let ((counts (make-hash-table)))
    (loop for n in numbers
          do (incf (gethash n counts 0)))
    counts))

(defun sort-by-count (counts)
  (sort (loop for key being the hash-keys of counts
                using (hash-value val)
              collect (list key val))
        #'>
        :key #'second))
