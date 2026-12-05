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
       (>= r 0)
       (>= c 0)
       (char= (char (aref grid r) c) #\#)))

(defun count-squares (grid)
  (let ((size (length grid)))                 ; the grid is square
    (loop for r below size
          sum (loop for c1 below size
                    when (tree-at-p grid r c1)            ; top-left must be a tree
                      sum (loop for c2 from (+ c1 1) below size
                                for k = (- c2 c1)
                                when (tree-at-p grid r c2)  ; top-right must be a tree
                                  count (and (tree-at-p grid (+ r k) c1)
                                             (tree-at-p grid (+ r k) c2)))))))

;;; Part 2

(defun tree-positions (grid)
  (let ((size (length grid)))
    (loop for r below size
          append (loop for c below size
                       when (tree-at-p grid r c)
                         collect (list r c)))))
