(define (digits num)
  (let loop ((num (abs num))
             (lst '()))
    (if (= num 0)
        lst
        (loop (quotient num 10) (cons (remainder num 10) lst)))))

(define (increasing? nums)
  (if (or (null? nums)
          (null? (cdr nums)))
      #t
      (and (<= (car nums) (cadr nums))
           (increasing? (cdr nums)))))

(define (decreasing? nums)
  (if (or (null? nums)
          (null? (cdr nums)))
      #t
      (and (>= (car nums) (cadr nums))
           (decreasing? (cdr nums)))))

(define (bouncy-num? num)
  (let ((digits (digits num)))
    (and (not (increasing? digits))
         (not (decreasing? digits)))))

(define (main)
  (do ((i 1 (+ i 1))
       (bouncy 0)
       (ratio 0))
      ((= ratio 99/100) (- i 1))
    (if (bouncy-num? i)
        (begin
          (set! bouncy (+ bouncy 1))
          (set! ratio (/ bouncy i))))))

(display (main))
(newline)
