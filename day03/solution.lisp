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

;;; For each ordered pair of trees A, B, turn the step A->B by 90 degrees,
;;; (a, b) -> (b, -a), to get the other two corners. Each square is found
;;; once from each of its 4 edges, so divide by 4.
(defun count-rotated-squares (grid)
  (let ((trees (tree-positions grid)))
    (/ (loop for (r1 c1) in trees                            ; tree A
             sum (loop for (r2 c2) in trees                  ; tree B
                       for a = (- r2 r1)                     ; step from A to B is (a, b)
                       for b = (- c2 c1)
                       count (and (not (= 0 b a))            ; B must not be A
                                  (tree-at-p grid (+ r2 b) (- c2 a))     ; C = B + (b, -a)
                                  (tree-at-p grid (+ r1 b) (- c1 a)))))  ; D = A + (b, -a)
       4)))

(defun solve (filename counter)
  (funcall counter (read-grid filename)))

;;; Part 1: (solve "day03/input.txt" #'count-squares)
;;; Part 2: (solve "day03/input.txt" #'count-rotated-squares)
