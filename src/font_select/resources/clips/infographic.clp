;;; Gałąź "Infographic" flowchartu (project-kind infographic): pytania i wnioski.
;;; Ładowana z fonts.clp; korzysta z szablonu question zdefiniowanego tam.

;;; ---------- Pytania ----------

(defrule ask-very-condensed
   (answer project-kind infographic)
   (not (answer very-condensed ?))
   (not (question (id very-condensed)))
   =>
   (assert (question (id very-condensed) (type single) (options yes no))))

(defrule ask-lot-of-tables
   (answer project-kind infographic)
   (answer very-condensed no)
   (not (answer lot-of-tables ?))
   (not (question (id lot-of-tables)))
   =>
   (assert (question (id lot-of-tables) (type single) (options yes no))))

(defrule ask-cried-watching-terminator
   (answer lot-of-tables no)
   (not (answer cried-watching-terminator ?))
   (not (question (id cried-watching-terminator)))
   =>
   (assert (question (id cried-watching-terminator) (type single) (options yes no))))

;;; Na flowcharcie to pytanie ma tylko odpowiedź YES.
(defrule ask-flowchart-looking-hot
   (answer cried-watching-terminator no)
   (not (answer flowchart-looking-hot ?))
   (not (question (id flowchart-looking-hot)))
   =>
   (assert (question (id flowchart-looking-hot) (type single) (options yes))))

;;; ---------- Rozwiązania (każda czcionka = wniosek reguły) ----------

(defrule recommend-univers
   (answer project-kind infographic) (answer very-condensed yes)
   => (assert (typeface univers)))

(defrule recommend-letter-gothic
   (answer very-condensed no) (answer lot-of-tables yes)
   => (assert (typeface letter-gothic)))

(defrule recommend-ocr
   (answer lot-of-tables no) (answer cried-watching-terminator yes)
   => (assert (typeface ocr)))

(defrule recommend-ff-din
   (answer cried-watching-terminator no) (answer flowchart-looking-hot yes)
   => (assert (typeface ff-din)))
