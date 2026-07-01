(library (cps cps)
  (export cps)
  (import
    (chezscheme)
    (match match))

  (define cps
    (letrec ([prim-set '(+ - * / =)]
             [cps* (lambda (expr* k)
                    (if (null? expr*)
                      (k '())
                      (cps (car expr*)
                        (let ([car-sym (gsym 'v)])
                          `(lambda (,car-sym)
                            ,(cps* (cdr expr*) (lambda (cdr-sym*) (k (cons car-sym cdr-sym*)))))))))]
             [gsym (let [(sym-id 0)]
                    (lambda (pref)
                      (set! sym-id (+ sym-id 1))
                      (string->symbol (format "~a~a" pref sym-id))))])
      (lambda (expr k)
        (match expr
          [,id (guard (not (pair? id))) `(,k ,id)]
          [(if ,c ,t-arm ,f-arm) (cps c (let [(c-sym (gsym 'v))]
                                         `(lambda (,c-sym)
                                           (if ,c-sym
                                            ,(cps t-arm k)
                                            ,(cps f-arm k)))))]
          [(lambda (,e* ...) ,body)
            (let [(k-call (gsym 'k))]
              `(,k (lambda (,e* ... ,k-call)
                    ,(cps body k-call))))]
          [(,prim ,rand* ...) (guard (memq prim prim-set))
            (cps* rand* (lambda (rand-sym*)
                         `(,k (,prim ,@rand-sym*))))]
          [(,rator ,rand* ...)
            (cps* rand* (lambda (rand-sym*)
                         (cps rator
                           (let ([rator-sym (gsym 'v)])
                             `(lambda (,rator-sym)
                               (,rator-sym ,@rand-sym* ,k))))))])))))
