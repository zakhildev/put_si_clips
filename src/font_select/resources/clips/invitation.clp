;;; Gałąź "Invitation" flowchartu (project-kind invitation): pytania i wnioski.
;;; Ładowana z fonts.clp; korzysta z szablonu question zdefiniowanego tam.

;;; ---------- Pytania ----------

(defrule ask-something-handwritten
   (answer project-kind invitation)
   (not (answer something-handwritten ?))
   (not (question (id something-handwritten)))
   =>
   (assert (question (id something-handwritten) (type single) (options yes no))))

(defrule ask-something-calligraphic
   (answer project-kind invitation)
   (answer something-handwritten yes)
   (not (answer something-calligraphic ?))
   (not (question (id something-calligraphic)))
   =>
   (assert (question (id something-calligraphic) (type single) (options yes no))))

(defrule ask-something-fancy
   (answer project-kind invitation)
   (answer something-handwritten no)
   (not (answer something-fancy ?))
   (not (question (id something-fancy)))
   =>
   (assert (question (id something-fancy) (type single) (options yes no))))

(defrule ask-hairlines
   (answer something-handwritten no)
   (answer something-fancy yes)
   (not (answer hairlines ?))
   (not (question (id hairlines)))
   =>
   (assert (question (id hairlines) (type single) (options thin-hairlines thinner-hairlines))))

(defrule ask-readability
   (answer something-fancy yes)
   (answer hairlines thinner-hairlines)
   (not (answer readability ?))
   (not (question (id readability)))
   =>
   (assert (question (id readability) (type single) (options yes no))))

;;; Na flowcharcie "Something fun, then?" nie ma odpowiedzi, a "Are you alone?"
;;; ma tylko YES: oba pytania mają jedną opcję.
(defrule ask-something-fun
   (answer something-handwritten no)
   (answer something-fancy no)
   (not (answer something-fun ?))
   (not (question (id something-fun)))
   =>
   (assert (question (id something-fun) (type single) (options yes))))

(defrule ask-are-you-alone
   (answer something-fancy no)
   (answer something-fun yes)
   (not (answer are-you-alone ?))
   (not (question (id are-you-alone)))
   =>
   (assert (question (id are-you-alone) (type single) (options yes))))

;;; ---------- Rozwiązania (każda czcionka = wniosek reguły) ----------
;;; Bodoni ma też ścieżkę w gałęzi Logo (recommend-bodoni-italian-restaurant).

(defrule recommend-zapfino
   (answer something-handwritten yes) (answer something-calligraphic yes)
   => (assert (typeface zapfino)))

(defrule recommend-ff-erikrighthand
   (answer something-handwritten yes) (answer something-calligraphic no)
   => (assert (typeface ff-erikrighthand)))

(defrule recommend-bodoni-thin-hairlines
   (answer something-fancy yes) (answer hairlines thin-hairlines)
   => (assert (typeface bodoni)))

(defrule recommend-walbaum
   (answer hairlines thinner-hairlines) (answer readability yes)
   => (assert (typeface walbaum)))

(defrule recommend-didot
   (answer hairlines thinner-hairlines) (answer readability no)
   => (assert (typeface didot)))

(defrule recommend-comic-sans
   (answer something-fun yes) (answer are-you-alone yes)
   => (assert (typeface comic-sans)))
