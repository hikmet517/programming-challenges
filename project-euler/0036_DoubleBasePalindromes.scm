(define (digits x base)
  (do ((lst '()))
      ((= x 0) lst)
    (set! lst (cons (remainder x base) lst))
    (set! x (quotient x base))))

(define (palindrome? num base)
  (let ((digits (digits num base)))
    (equal? digits (reverse digits))))

(define (double-base-palindrome? num)
  (and (palindrome? num 10)
       (palindrome? num 2)))

(define (main)
  (let recur ((i 1)
              (acc 0))
    (if (> i 1000000)
        acc
        (recur (+ i 1)
               (if (double-base-palindrome? i)
                   (begin
                     (display "double base: ")
                     (display i)
                     (newline)
                     (+ acc i))
                   acc)))))

(display (main))
(newline)
