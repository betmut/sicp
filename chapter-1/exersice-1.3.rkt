#lang sicp

;;define a procedure p with no parameters that call the procedure itself
(define (p) (p))

;;define a procedure called test with paramter x and y that return 0 if x=0, otherwise return y
(define (test x y)
  (if (= x 0)
      0
      y))

;;evaluate the test procedure with argument 0 and the procedure p
(test 0 (p))

;;it evaluate the arguments first (this evaluate the procedure p, since it calls itself, it gets
;;infinite recursion which return nothing)