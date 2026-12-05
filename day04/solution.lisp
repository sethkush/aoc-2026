;;;; Advent of Code 2026, Day 4: Perilous Pier

(defun compatible-p (a b)
  (or (char= a b)
      (char= a #\?)
      (char= b #\?)))

(defun period-works-p (barcode p)
  (let ((n (length barcode)))
    (loop for i below n
          always (loop for j from (+ i p) below n by p
                       always (compatible-p (char barcode i) (char barcode j))))))

(defun min-period (barcode)
  (loop for p from 1 to (length barcode)
        when (period-works-p barcode p)
          return p))

(defun solve (filename)
  (with-open-file (stream filename)
    (loop for line = (read-line stream nil)
          while line
          sum (min-period line))))

;;; Part 2: the whole file is one barcode.

(defun read-joined (filename)
  (with-open-file (in filename)
    (with-output-to-string (out)
      (loop for line = (read-line in nil)
            while line
            do (write-string line out)))))

;;; Part 1: (solve "day04/input.txt")
;;; Part 2: (min-period (read-joined "day04/input.txt"))
