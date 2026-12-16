;;; Gałąź "Infographic" flowchartu (rodzaj-projektu infografika): pytania i wnioski.
;;; Ładowana z fonts.clp; korzysta z szablonu pytanie zdefiniowanego tam.

;;; ---------- Pytania ----------

(defrule pytaj-bardzo-waska
   (odpowiedz rodzaj-projektu infografika)
   (not (odpowiedz bardzo-waska ?))
   (not (pytanie (id bardzo-waska)))
   =>
   (assert (pytanie (id bardzo-waska) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-duzo-tabel
   (odpowiedz rodzaj-projektu infografika)
   (odpowiedz bardzo-waska nie)
   (not (odpowiedz duzo-tabel ?))
   (not (pytanie (id duzo-tabel)))
   =>
   (assert (pytanie (id duzo-tabel) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-plakal-na-terminatorze
   (odpowiedz duzo-tabel nie)
   (not (odpowiedz plakal-na-terminatorze ?))
   (not (pytanie (id plakal-na-terminatorze)))
   =>
   (assert (pytanie (id plakal-na-terminatorze) (typ jednokrotny) (opcje tak nie))))

;;; Na flowcharcie to pytanie ma tylko odpowiedź TAK.
(defrule pytaj-schemat-wyglada-goraco
   (odpowiedz plakal-na-terminatorze nie)
   (not (odpowiedz schemat-wyglada-goraco ?))
   (not (pytanie (id schemat-wyglada-goraco)))
   =>
   (assert (pytanie (id schemat-wyglada-goraco) (typ jednokrotny) (opcje tak))))

;;; ---------- Rozwiązania (każda czcionka = wniosek reguły) ----------

(defrule wniosek-univers
   (odpowiedz rodzaj-projektu infografika) (odpowiedz bardzo-waska tak)
   => (assert (czcionka univers)))

(defrule wniosek-letter-gothic
   (odpowiedz bardzo-waska nie) (odpowiedz duzo-tabel tak)
   => (assert (czcionka letter-gothic)))

(defrule wniosek-ocr
   (odpowiedz duzo-tabel nie) (odpowiedz plakal-na-terminatorze tak)
   => (assert (czcionka ocr)))

(defrule wniosek-ff-din
   (odpowiedz plakal-na-terminatorze nie) (odpowiedz schemat-wyglada-goraco tak)
   => (assert (czcionka ff-din)))
