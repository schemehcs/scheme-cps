(import
  (cps cps)
  (chezscheme))

(pretty-print (cps
               '((lambda (f) (f f 10))
                 (lambda (f n)
                  (if (= n 1)
                   1
                   [* n (f f (- n 1))])))
               '(lambda (v) v)))

#|
((lambda (v1)
   ((lambda (v2) (v2 v1 (lambda (v) v)))
     (lambda (f k3)
       ((lambda (v4)
          ((lambda (v5) ((lambda (v6) (v6 v4 v5 k3)) f)) 10))
         f))))
  (lambda (f n k7)
    ((lambda (v16)
       ((lambda (v17)
          ((lambda (v8)
             (if v8
                 (k7 1)
                 ((lambda (v9)
                    ((lambda (v11)
                       ((lambda (v14)
                          ((lambda (v15)
                             ((lambda (v12)
                                ((lambda (v13)
                                   (v13 v11
                                        v12
                                        (lambda (v10) (k7 (* v9 v10)))))
                                  f))
                               (- v14 v15)))
                            1))
                         n))
                      f))
                   n)))
            (= v16 v17)))
         1))
      n)))
|#
