;;; Gałąź "Logo" flowchartu (project-kind logo): pytania i wnioski.
;;; Ładowana z fonts.clp; korzysta z szablonu question zdefiniowanego tam.
;;; Dwie podgałęzie: sans serif i serif.

;;; ---------- Pytania ----------

(defrule ask-logo-style
   (answer project-kind logo)
   (not (answer logo-style ?))
   (not (question (id logo-style)))
   =>
   (assert (question (id logo-style) (type single) (options sans-serif serif))))

;;; --- Bezszeryfowe ---

(defrule ask-like-geometrics
   (answer logo-style sans-serif)
   (not (answer like-geometrics ?))
   (not (question (id like-geometrics)))
   =>
   (assert (question (id like-geometrics) (type single) (options yes no))))

(defrule ask-like-futura
   (answer logo-style sans-serif)
   (answer like-geometrics yes)
   (not (answer like-futura ?))
   (not (question (id like-futura)))
   =>
   (assert (question (id like-futura) (type single) (options yes no))))

(defrule ask-neo-grotesk
   (answer logo-style sans-serif)
   (answer like-geometrics no)
   (not (answer neo-grotesk ?))
   (not (question (id neo-grotesk)))
   =>
   (assert (question (id neo-grotesk) (type single) (options yes no))))

(defrule ask-science-fiction-movies
   (answer like-geometrics no)
   (answer neo-grotesk yes)
   (not (answer science-fiction-movies ?))
   (not (question (id science-fiction-movies)))
   =>
   (assert (question (id science-fiction-movies) (type single) (options good bad))))

(defrule ask-something-humanistic
   (answer like-geometrics no)
   (answer neo-grotesk no)
   (not (answer something-humanistic ?))
   (not (question (id something-humanistic)))
   =>
   (assert (question (id something-humanistic) (type single) (options yes no))))

(defrule ask-look-of-adobe
   (answer neo-grotesk no)
   (answer something-humanistic yes)
   (not (answer look-of-adobe ?))
   (not (question (id look-of-adobe)))
   =>
   (assert (question (id look-of-adobe) (type single) (options yes no))))

(defrule ask-something-classic
   (answer neo-grotesk no)
   (answer something-humanistic no)
   (not (answer something-classic ?))
   (not (question (id something-classic)))
   =>
   (assert (question (id something-classic) (type single) (options yes no))))

;;; Na flowcharcie to stwierdzenie ma tylko odpowiedź OK.
(defrule ask-only-decorative
   (answer something-humanistic no)
   (answer something-classic no)
   (not (answer only-decorative ?))
   (not (question (id only-decorative)))
   =>
   (assert (question (id only-decorative) (type single) (options ok))))

;;; --- Szeryfowe ---

(defrule ask-semi-sans-semi-serif
   (answer logo-style serif)
   (not (answer semi-sans-semi-serif ?))
   (not (question (id semi-sans-semi-serif)))
   =>
   (assert (question (id semi-sans-semi-serif) (type single) (options good bad))))

(defrule ask-got-serifs-got-sans
   (answer logo-style serif)
   (answer semi-sans-semi-serif bad)
   (not (answer got-serifs-got-sans ?))
   (not (question (id got-serifs-got-sans)))
   =>
   (assert (question (id got-serifs-got-sans) (type single) (options good bad))))

(defrule ask-italian-restaurant
   (answer semi-sans-semi-serif bad)
   (answer got-serifs-got-sans bad)
   (not (answer italian-restaurant ?))
   (not (question (id italian-restaurant)))
   =>
   (assert (question (id italian-restaurant) (type single) (options yes no))))

(defrule ask-office-correspondence
   (answer got-serifs-got-sans bad)
   (answer italian-restaurant no)
   (not (answer office-correspondence ?))
   (not (question (id office-correspondence)))
   =>
   (assert (question (id office-correspondence) (type single) (options yes no))))

;;; Na flowcharcie to stwierdzenie ma tylko odpowiedź OK.
(defrule ask-classic-waiting
   (answer italian-restaurant no)
   (answer office-correspondence no)
   (not (answer classic-waiting ?))
   (not (question (id classic-waiting)))
   =>
   (assert (question (id classic-waiting) (type single) (options ok))))

;;; ---------- Rozwiązania (każda czcionka = wniosek reguły) ----------
;;; Helvetica i Bodoni mają też ścieżki w innych gałęziach: osobna reguła na każdą ścieżkę.

(defrule recommend-futura
   (answer like-geometrics yes) (answer like-futura yes)
   => (assert (typeface futura)))

(defrule recommend-metro
   (answer like-geometrics yes) (answer like-futura no)
   => (assert (typeface metro)))

(defrule recommend-eurostile
   (answer neo-grotesk yes) (answer science-fiction-movies good)
   => (assert (typeface eurostile)))

(defrule recommend-helvetica-science-fiction
   (answer neo-grotesk yes) (answer science-fiction-movies bad)
   => (assert (typeface helvetica)))

(defrule recommend-myriad
   (answer something-humanistic yes) (answer look-of-adobe yes)
   => (assert (typeface myriad)))

(defrule recommend-frutiger
   (answer something-humanistic yes) (answer look-of-adobe no)
   => (assert (typeface frutiger)))

(defrule recommend-akzidenz-grotesk
   (answer something-humanistic no) (answer something-classic yes)
   => (assert (typeface akzidenz-grotesk)))

(defrule recommend-peignot
   (answer something-classic no) (answer only-decorative ok)
   => (assert (typeface peignot)))

(defrule recommend-rotis
   (answer logo-style serif) (answer semi-sans-semi-serif good)
   => (assert (typeface rotis)))

(defrule recommend-fedra
   (answer semi-sans-semi-serif bad) (answer got-serifs-got-sans good)
   => (assert (typeface fedra)))

(defrule recommend-bodoni-italian-restaurant
   (answer got-serifs-got-sans bad) (answer italian-restaurant yes)
   => (assert (typeface bodoni)))

(defrule recommend-lexicon
   (answer italian-restaurant no) (answer office-correspondence yes)
   => (assert (typeface lexicon)))

(defrule recommend-palatino
   (answer office-correspondence no) (answer classic-waiting ok)
   => (assert (typeface palatino)))
