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

;;; Reading the input: each reader returns a list of barcodes.

(defun read-barcodes (filename)
  "Part 1: each line is its own barcode."
  (with-open-file (stream filename)
    (loop for line = (read-line stream nil)
          while line
          collect line)))

(defun read-joined (filename)
  (with-open-file (in filename)
    (with-output-to-string (out)
      (loop for line = (read-line in nil)
            while line
            do (write-string line out)))))

(defun read-one-barcode (filename)
  "Part 2: the whole file is one barcode, so return a list of just that one."
  (list (read-joined filename)))

(defun solve (filename reader)
  (loop for barcode in (funcall reader filename)
        sum (min-period barcode)))

;;; Part 1: (solve "day04/input.txt" #'read-barcodes)
;;; Part 2: (solve "day04/input.txt" #'read-one-barcode)
