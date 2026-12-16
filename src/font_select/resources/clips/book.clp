;;; Gałąź "Book" flowchartu (project-kind book): pytania i wnioski.
;;; Ładowana z fonts.clp; korzysta z szablonu question zdefiniowanego tam.

;;; ---------- Pytania ----------

(defrule ask-completely-in-doubt
   (answer project-kind book)
   (not (answer completely-in-doubt ?))
   (not (question (id completely-in-doubt)))
   =>
   (assert (question (id completely-in-doubt) (type single) (options yes no))))

(defrule ask-champion-in-usability
   (answer project-kind book)
   (answer completely-in-doubt no)
   (not (answer champion-in-usability ?))
   (not (question (id champion-in-usability)))
   =>
   (assert (question (id champion-in-usability) (type single) (options yes no))))

(defrule ask-everybody-loves-garamond
   (answer project-kind book)
   (answer champion-in-usability no)
   (not (answer everybody-loves-garamond ?))
   (not (question (id everybody-loves-garamond)))
   =>
   (assert (question (id everybody-loves-garamond) (type single) (options yes no))))

(defrule ask-larger-eye
   (answer everybody-loves-garamond yes)
   (not (answer larger-eye ?))
   (not (question (id larger-eye)))
   =>
   (assert (question (id larger-eye) (type single) (options yes no))))

(defrule ask-want-sans-serif
   (answer everybody-loves-garamond no)
   (not (answer want-sans-serif ?))
   (not (question (id want-sans-serif)))
   =>
   (assert (question (id want-sans-serif) (type single) (options yes no))))

(defrule ask-opinion-of-eric-gill
   (answer want-sans-serif no)
   (not (answer opinion-of-eric-gill ?))
   (not (question (id opinion-of-eric-gill)))
   =>
   (assert (question (id opinion-of-eric-gill) (type single) (options good bad))))

(defrule ask-humanistic-forms
   (answer opinion-of-eric-gill bad)
   (not (answer humanistic-forms ?))
   (not (question (id humanistic-forms)))
   =>
   (assert (question (id humanistic-forms) (type single) (options yes no))))

(defrule ask-question-of-food
   (answer humanistic-forms yes)
   (not (answer question-of-food ?))
   (not (question (id question-of-food)))
   =>
   (assert (question (id question-of-food) (type single) (options gouda emmental))))

;;; ---------- Rozwiązania (każda czcionka = wniosek reguły) ----------

(defrule recommend-caslon
   (answer project-kind book) (answer completely-in-doubt yes)
   => (assert (typeface caslon)))

(defrule recommend-minion
   (answer project-kind book) (answer champion-in-usability yes)
   => (assert (typeface minion)))

(defrule recommend-sabon
   (answer everybody-loves-garamond yes) (answer larger-eye yes)
   => (assert (typeface sabon)))

(defrule recommend-garamond
   (answer everybody-loves-garamond yes) (answer larger-eye no)
   => (assert (typeface garamond)))

(defrule recommend-optima
   (answer project-kind book) (answer want-sans-serif yes)
   => (assert (typeface optima)))

(defrule recommend-joanna
   (answer opinion-of-eric-gill good)
   => (assert (typeface joanna)))

(defrule recommend-baskerville
   (answer opinion-of-eric-gill bad) (answer humanistic-forms no)
   => (assert (typeface baskerville)))

(defrule recommend-ff-scala
   (answer humanistic-forms yes) (answer question-of-food gouda)
   => (assert (typeface ff-scala)))

(defrule recommend-syntax
   (answer humanistic-forms yes) (answer question-of-food emmental)
   => (assert (typeface syntax)))
