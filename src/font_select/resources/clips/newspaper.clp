;;; Gałąź "Newspaper" flowchartu (project-kind newspaper): pytania i wnioski.
;;; Ładowana z fonts.clp; korzysta z szablonu question zdefiniowanego tam.
;;; Trzy podgałęzie: text face, display i combination.
;;; Ścieżka combination -> Spiekermann NO -> Netherlands NO kończy się bez czcionki
;;; ("Get out of my flowchart!").

;;; ---------- Pytania ----------

(defrule ask-newspaper-face
   (answer project-kind newspaper)
   (not (answer newspaper-face ?))
   (not (question (id newspaper-face)))
   =>
   (assert (question (id newspaper-face) (type single)
                     (options text-face display combination))))

;;; --- Krój tekstowy ---

(defrule ask-called-boring
   (answer newspaper-face text-face)
   (not (answer called-boring ?))
   (not (question (id called-boring)))
   =>
   (assert (question (id called-boring) (type single) (options yes no))))

(defrule ask-heavily-used
   (answer newspaper-face text-face)
   (answer called-boring no)
   (not (answer heavily-used ?))
   (not (question (id heavily-used)))
   =>
   (assert (question (id heavily-used) (type single) (options yes no))))

(defrule ask-award-winning
   (answer heavily-used no)
   (not (answer award-winning ?))
   (not (question (id award-winning)))
   =>
   (assert (question (id award-winning) (type single) (options good bad))))

;;; --- Krój nagłówkowy ---

(defrule ask-like-it-traditional
   (answer newspaper-face display)
   (not (answer like-it-traditional ?))
   (not (question (id like-it-traditional)))
   =>
   (assert (question (id like-it-traditional) (type single) (options yes no))))

(defrule ask-okay-if-swiss
   (answer newspaper-face display)
   (answer like-it-traditional yes)
   (not (answer okay-if-swiss ?))
   (not (question (id okay-if-swiss)))
   =>
   (assert (question (id okay-if-swiss) (type single) (options yes no))))

(defrule ask-question-of-age
   (answer like-it-traditional yes)
   (answer okay-if-swiss no)
   (not (answer question-of-age ?))
   (not (question (id question-of-age)))
   =>
   (assert (question (id question-of-age) (type single) (options new old))))

(defrule ask-modern-yet-plainspoken
   (answer newspaper-face display)
   (answer like-it-traditional no)
   (not (answer modern-yet-plainspoken ?))
   (not (question (id modern-yet-plainspoken)))
   =>
   (assert (question (id modern-yet-plainspoken) (type single) (options yes no))))

(defrule ask-live-in-the-nineties
   (answer like-it-traditional no)
   (answer modern-yet-plainspoken no)
   (not (answer live-in-the-nineties ?))
   (not (question (id live-in-the-nineties)))
   =>
   (assert (question (id live-in-the-nineties) (type single) (options yes no))))

;;; --- Kombinacja ---

(defrule ask-spiekermann-mostly-right
   (answer newspaper-face combination)
   (not (answer spiekermann-mostly-right ?))
   (not (question (id spiekermann-mostly-right)))
   =>
   (assert (question (id spiekermann-mostly-right) (type single) (options yes no))))

(defrule ask-netherlands-nice
   (answer newspaper-face combination)
   (answer spiekermann-mostly-right no)
   (not (answer netherlands-nice ?))
   (not (question (id netherlands-nice)))
   =>
   (assert (question (id netherlands-nice) (type single) (options yes no))))

;;; Na flowcharcie to stwierdzenie ma tylko odpowiedź OK.
(defrule ask-spiky-serifs
   (answer spiekermann-mostly-right no)
   (answer netherlands-nice yes)
   (not (answer spiky-serifs ?))
   (not (question (id spiky-serifs)))
   =>
   (assert (question (id spiky-serifs) (type single) (options ok))))

;;; ---------- Rozwiązania (każda czcionka = wniosek reguły) ----------
;;; Helvetica i Arnhem mają kilka ścieżek: osobna reguła na każdą ścieżkę.

(defrule recommend-times
   (answer newspaper-face text-face) (answer called-boring yes)
   => (assert (typeface times)))

(defrule recommend-miller
   (answer called-boring no) (answer heavily-used yes)
   => (assert (typeface miller)))

(defrule recommend-proforma
   (answer heavily-used no) (answer award-winning good)
   => (assert (typeface proforma)))

(defrule recommend-arnhem-award-winning
   (answer heavily-used no) (answer award-winning bad)
   => (assert (typeface arnhem)))

(defrule recommend-helvetica-swiss
   (answer like-it-traditional yes) (answer okay-if-swiss yes)
   => (assert (typeface helvetica)))

(defrule recommend-interstate
   (answer okay-if-swiss no) (answer question-of-age new)
   => (assert (typeface interstate)))

(defrule recommend-franklin-gothic
   (answer okay-if-swiss no) (answer question-of-age old)
   => (assert (typeface franklin-gothic)))

(defrule recommend-gotham
   (answer like-it-traditional no) (answer modern-yet-plainspoken yes)
   => (assert (typeface gotham)))

(defrule recommend-helvetica-nineties
   (answer modern-yet-plainspoken no) (answer live-in-the-nineties yes)
   => (assert (typeface helvetica)))

(defrule recommend-ff-meta
   (answer modern-yet-plainspoken no) (answer live-in-the-nineties no)
   => (assert (typeface ff-meta)))

(defrule recommend-arnhem-spiekermann
   (answer newspaper-face combination) (answer spiekermann-mostly-right yes)
   => (assert (typeface arnhem)))

(defrule recommend-swift
   (answer netherlands-nice yes) (answer spiky-serifs ok)
   => (assert (typeface swift)))
