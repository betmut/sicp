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

;; applicative-order evaluation:
;; it evaluates the arguments first,
;; but it failed to evaluate procedure p because infinite recursion

;; normal-order evaluation:
;; it expands the procedure definition first, since the first condition is met (x = 0), it doesnt evaluate procedure p, which
;; return 0