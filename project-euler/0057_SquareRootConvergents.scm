(define (converge num iter)
  (if (= iter 1)
      num
      (/ 1
         (+ (/ 1 num)
            (converge num (- iter 1))))))

(define (converge-square-root iter)
  (+ 1 (converge (/ 1 2) iter)))

(define (num-digits num)
  (let loop ((num (abs num))
             (count 0))
    (if (= num 0)
        count
        (loop (quotient num 10)
              (+ count 1)))))

(define (main)
  (do ((i 1 (+ i 1))
       (count 0))
      ((> i 1000)
       count)
    (let ((c (converge-square-root i)))
      (if (> (num-digits (numerator c))
             (num-digits (denominator c)))
          (set! count (+ count 1))))))

(display (main))
(newline)
