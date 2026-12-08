; Modulo and power examples.

; Basic modulo
(mod 10 3)
(mod 7 2)
(mod 20 5)

; Basic power
(pow 2 3)
(pow 5 2)
(pow 9 0.5)

; Using mod/pow in expressions
(+ (mod 10 4) (pow 2 5))
(define square (lambda (x) (pow x 2)))
(square 7)

; Combine with conditionals / recursion
(define is-even (lambda (n) (= (mod n 2) 0)))
(is-even 10)
(is-even 11)

(define pow-int (lambda (base exp)
  (if (= exp 0)
      1
      (* base (pow-int base (- exp 1))))))
(pow-int 3 4)
