;;; Gałąź "Invitation" flowchartu (rodzaj-projektu zaproszenie): pytania i wnioski.
;;; Ładowana z fonts.clp; korzysta z szablonu pytanie zdefiniowanego tam.

;;; ---------- Pytania ----------

(defrule pytaj-odreczne
   (odpowiedz rodzaj-projektu zaproszenie)
   (not (odpowiedz odreczne ?))
   (not (pytanie (id odreczne)))
   =>
   (assert (pytanie (id odreczne) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-kaligraficzne
   (odpowiedz rodzaj-projektu zaproszenie)
   (odpowiedz odreczne tak)
   (not (odpowiedz kaligraficzne ?))
   (not (pytanie (id kaligraficzne)))
   =>
   (assert (pytanie (id kaligraficzne) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-wymyslne
   (odpowiedz rodzaj-projektu zaproszenie)
   (odpowiedz odreczne nie)
   (not (odpowiedz wymyslne ?))
   (not (pytanie (id wymyslne)))
   =>
   (assert (pytanie (id wymyslne) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-kreski-wloskowe
   (odpowiedz odreczne nie)
   (odpowiedz wymyslne tak)
   (not (odpowiedz kreski-wloskowe ?))
   (not (pytanie (id kreski-wloskowe)))
   =>
   (assert (pytanie (id kreski-wloskowe) (typ jednokrotny) (opcje cienkie ciensze))))

(defrule pytaj-czytelnosc
   (odpowiedz wymyslne tak)
   (odpowiedz kreski-wloskowe ciensze)
   (not (odpowiedz czytelnosc ?))
   (not (pytanie (id czytelnosc)))
   =>
   (assert (pytanie (id czytelnosc) (typ jednokrotny) (opcje tak nie))))

;;; Na flowcharcie "Something fun, then?" nie ma odpowiedzi, a "Are you alone?"
;;; ma tylko TAK: oba pytania mają jedną opcję.
(defrule pytaj-cos-zabawnego
   (odpowiedz odreczne nie)
   (odpowiedz wymyslne nie)
   (not (odpowiedz cos-zabawnego ?))
   (not (pytanie (id cos-zabawnego)))
   =>
   (assert (pytanie (id cos-zabawnego) (typ jednokrotny) (opcje tak))))

(defrule pytaj-jestes-sam
   (odpowiedz wymyslne nie)
   (odpowiedz cos-zabawnego tak)
   (not (odpowiedz jestes-sam ?))
   (not (pytanie (id jestes-sam)))
   =>
   (assert (pytanie (id jestes-sam) (typ jednokrotny) (opcje tak))))

;;; ---------- Rozwiązania (każda czcionka = wniosek reguły) ----------
;;; Bodoni ma też ścieżkę w gałęzi Logo (wniosek-bodoni-wloska-restauracja).

(defrule wniosek-zapfino
   (odpowiedz odreczne tak) (odpowiedz kaligraficzne tak)
   => (assert (czcionka zapfino)))

(defrule wniosek-ff-erikrighthand
   (odpowiedz odreczne tak) (odpowiedz kaligraficzne nie)
   => (assert (czcionka ff-erikrighthand)))

(defrule wniosek-bodoni-kreski-wloskowe
   (odpowiedz wymyslne tak) (odpowiedz kreski-wloskowe cienkie)
   => (assert (czcionka bodoni)))

(defrule wniosek-walbaum
   (odpowiedz kreski-wloskowe ciensze) (odpowiedz czytelnosc tak)
   => (assert (czcionka walbaum)))

(defrule wniosek-didot
   (odpowiedz kreski-wloskowe ciensze) (odpowiedz czytelnosc nie)
   => (assert (czcionka didot)))

(defrule wniosek-comic-sans
   (odpowiedz cos-zabawnego tak) (odpowiedz jestes-sam tak)
   => (assert (czcionka comic-sans)))
