(define (digits x)
  (let loop ((x (abs x))
             (lst '()))
    (if (= x 0)
        lst
        (loop (quotient x 10) (cons (remainder x 10) lst)))))

(define (sum lst)
  (apply + lst))

(define (main)
  (let ((digits-sum-max 1))
    (do ((i 0 (+ i 1)))
        ((= i 100) digits-sum-max)
      (do ((j 0 (+ j 1)))
          ((= j 100))
        (let ((digits-sum (sum (digits (expt i j)))))
          (if (> digits-sum digits-sum-max)
              (set! digits-sum-max digits-sum)))))))

(display "solution: ")
(display (main))
(newline)
