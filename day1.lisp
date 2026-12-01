#!/usr/bin/env sbcl --script

(require :uiop)

(defun enumerate (lst &optional acc)
  (if lst
      (enumerate
       (remove (car lst) lst)
       (cons (cons (car lst) (count (car lst) lst))
	     acc))
      acc))

(let* ((nums (mapcar #'parse-integer (uiop:read-file-lines "day1.txt")))
       (count (sort (enumerate nums) #'> :key #'cdr))
       (top-3 (reduce #'* (subseq count 0 3) :key #'car))
       (bot-3 (reduce #'* (last count 3) :key #'car)))
  (format t "~a~%~a~%" top-3 bot-3))
