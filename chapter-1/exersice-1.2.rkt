#lang sicp

(define (square x)
  (* x x))

(define (sum-of-square x y)
  (+ (square x) (square y)))

(define (first-larger x y z)
  (cond ((and (>= x y) (>= x z)) x)
        ((and (>= y x) (>= y z)) y)
        ((and (>= z x) (>= z y)) z)
  ))

(define (second-larger x y z)
  (cond ((and (< x (first-larger x y z)) (or (>= x z) (>= x y))) x)
        ((and (< y (first-larger x y z)) (or (>= y z) (>= y x))) y)
        ((and (< z (first-larger x y z)) (or (>= z y) (>= z x))) z)

        ((and (= x (first-larger x y z))) x)
        ((and (= y (first-larger x y z))) y)
        ((and (= z (first-larger x y z))) z)
  ))

;;my first attempt
(define (sum-square-two-larger-number x y z)
  (sum-of-square (first-larger x y z) (second-larger x y z)))

;;the efficient solution
(define (sum-square-two-largest-numbers x y z)
  (cond ((and (<= x y) (<= x z)) (sum-of-square y z))
        ((and (<= y x) (<= y z)) (sum-of-square x z))
        ((and (<= z x) (<= z y)) (sum-of-square x y))
  ))

(sum-square-two-larger-number 3 3 2)
(sum-square-two-largest-numbers 3 3 2)

(sum-square-two-larger-number 4 2 -7)
(sum-square-two-largest-numbers 4 2 -7)

(sum-square-two-larger-number 5 -10 3)