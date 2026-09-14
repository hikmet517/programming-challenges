(define (factorial n)
  (let loop ((iter 1)
             (acc 1))
    (if (> iter n)
        acc
        (loop (+ iter 1) (* acc iter)))))

(define (permutation n r)
  (let loop ((iter 0)
             (acc 1))
    (if (= iter r)
        acc
        (loop (+ iter 1) (* acc (- n iter))))))

(define (combination n r)
  (/ (permutation n r)
     (factorial r)))

(define (main)
  (let ((count 0))
    (do ((n 0 (+ n 1)))
        ((> n 100) count)
      (do ((i 0 (+ i 1)))
          ((> i n))
        (let ((c (combination n i)))
          (if (> c 1000000)
              (set! count (+ count 1))))))))

(display "solution: ")
(display (main))
(newline)
