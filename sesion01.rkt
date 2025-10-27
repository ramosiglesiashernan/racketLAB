
(define estudiantes
  (list
   (list "Ana"   20 "Informatica" 9.1)
   (list "Luis"  22 "Matematicas" 7.8)
   (list "Marta" 19 "Informatica" 8.5)
   (list "Pedro" 21 "Fisica"      6.9)
   (list "Lucia" 20 "Matematicas" 9.7)))

;; Cantidad de estudiantes.
(length estudiantes) ; => 5

;; Obtener solo los nombres de todos los estudiantes.
(define nombres
  (map first estudiantes)) ; => ("Ana" "Luis" "Marta" "Pedro" "Lucia")

;; Filtrar los estudiantes de “Informatica”.
(define informatica
  (filter (lambda (x) (string=? (list-ref x 2) "Informatica")) estudiantes)) ; => (("Ana" 20 "Informatica" 9.1) ("Marta" 19 "Informatica" 8.5))

;; Promedio de notas.
(define promedio
  (/ (apply + (map (lambda (x) (list-ref x 3)) estudiantes)) (length estudiantes))) ; => 8.4

;; Estudiantes con nota mayor a 8.0.
(define mas8
  (filter (lambda (x) (> (list-ref x 3) 8)) estudiantes)) ; => (("Ana" 20 "Informatica" 9.1) ("Marta" 19 "Informatica" 8.5) ("Lucia" 20 "Matematicas" 9.7))

;; El estudiante más joven.
(define joven
  (apply min (map (lambda (x) (list-ref x 1)) estudiantes))) ; => 19

;; Lista de nombres ordenados por nota (descendente).
(define ordenados
  (sort estudiantes
        (lambda (a b) (>(list-ref a 3)(list-ref b 3)))))
(map first ordenados) ; => ("Lucia" "Ana" "Marta" "Luis" "Pedro")