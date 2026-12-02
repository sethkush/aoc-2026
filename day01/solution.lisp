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

(defun sort-by-count (counts sortfun)
  (sort (loop for key being the hash-keys of counts
                using (hash-value val)
              collect (list key val))
        sortfun
        :key #'second))

(defun solve (filename sortfun)
  (reduce #'*
          (mapcar #'first
                  (subseq (sort-by-count (count-occurrences (read-numbers filename)) sortfun)
                          0 3))))

;;; Part 1: (solve "day01/input.txt" #'>)   ; three most common IDs
;;; Part 2: (solve "day01/input.txt" #'<)   ; three least common IDs
