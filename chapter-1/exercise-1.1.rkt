#lang sicp


(+ 5 3 2)
(+ 4 3 (- 9 5))
(- 9 1)
(define a 3)
(define b (+ a 1))
(+ a b (* a b))
(= a (- b 2))

(define (square x)
  (* x x))

(define (sum-of-squares x y)
  (+ (square x) (square y)))

;(define (abs x)
;  (cond ((> x 0) x)
;        ((= x 0) 0)
;        ((< x 0) (- 0 x))))

(define (abs x)
  (cond ((< x 0) (- x))
        (else x)))


(sum-of-squares (+ 5 1) (* 5 2))
(abs -3)