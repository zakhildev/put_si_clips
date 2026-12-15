;;; Baza wiedzy: wybór czcionki (PoC: gałąź "ksiazka").
;;; Fakty dziedzinowe: (odpowiedz <temat> <wartość>), wnioski: (czcionka <nazwa>).
;;; Pytania są generowane przez reguły, na podstawie wcześniejszych odpowiedzi.

(deftemplate pytanie
   (slot id)
   (slot typ (allowed-symbols jednokrotny wielokrotny))
   (multislot opcje))

;;; ---------- Pytania ----------

(defrule pytanie-odpowiedziane
   ?q <- (pytanie (id ?id))
   (odpowiedz ?id ?)
   =>
   (retract ?q))

(defrule pytaj-rodzaj-projektu
   (not (odpowiedz rodzaj-projektu ?))
   (not (pytanie (id rodzaj-projektu)))
   =>
   (assert (pytanie (id rodzaj-projektu) (typ jednokrotny)
                     (opcje ksiazka infografika gazeta zaproszenie logo))))

(defrule pytaj-pelne-watpliwosci
   (odpowiedz rodzaj-projektu ksiazka)
   (not (odpowiedz pelne-watpliwosci ?))
   (not (pytanie (id pelne-watpliwosci)))
   =>
   (assert (pytanie (id pelne-watpliwosci) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-mistrz-uzytecznosci
   (odpowiedz rodzaj-projektu ksiazka)
   (odpowiedz pelne-watpliwosci nie)
   (not (odpowiedz mistrz-uzytecznosci ?))
   (not (pytanie (id mistrz-uzytecznosci)))
   =>
   (assert (pytanie (id mistrz-uzytecznosci) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-kocha-garamonda
   (odpowiedz rodzaj-projektu ksiazka)
   (odpowiedz mistrz-uzytecznosci nie)
   (not (odpowiedz kocha-garamonda ?))
   (not (pytanie (id kocha-garamonda)))
   =>
   (assert (pytanie (id kocha-garamonda) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-wieksze-oko
   (odpowiedz kocha-garamonda tak)
   (not (odpowiedz wieksze-oko ?))
   (not (pytanie (id wieksze-oko)))
   =>
   (assert (pytanie (id wieksze-oko) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-chce-bezszeryfowa
   (odpowiedz kocha-garamonda nie)
   (not (odpowiedz chce-bezszeryfowa ?))
   (not (pytanie (id chce-bezszeryfowa)))
   =>
   (assert (pytanie (id chce-bezszeryfowa) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-opinia-o-gillu
   (odpowiedz chce-bezszeryfowa nie)
   (not (odpowiedz opinia-o-gillu ?))
   (not (pytanie (id opinia-o-gillu)))
   =>
   (assert (pytanie (id opinia-o-gillu) (typ jednokrotny) (opcje dobrze zle))))

(defrule pytaj-formy-humanistyczne
   (odpowiedz opinia-o-gillu zle)
   (not (odpowiedz formy-humanistyczne ?))
   (not (pytanie (id formy-humanistyczne)))
   =>
   (assert (pytanie (id formy-humanistyczne) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-ser
   (odpowiedz formy-humanistyczne tak)
   (not (odpowiedz ser ?))
   (not (pytanie (id ser)))
   =>
   (assert (pytanie (id ser) (typ jednokrotny) (opcje gouda ementaler))))

;;; ---------- Rozwiązania (każda czcionka = wniosek reguły) ----------

(defrule wniosek-caslon
   (odpowiedz rodzaj-projektu ksiazka) (odpowiedz pelne-watpliwosci tak)
   => (assert (czcionka caslon)))

(defrule wniosek-minion
   (odpowiedz rodzaj-projektu ksiazka) (odpowiedz mistrz-uzytecznosci tak)
   => (assert (czcionka minion)))

(defrule wniosek-sabon
   (odpowiedz kocha-garamonda tak) (odpowiedz wieksze-oko tak)
   => (assert (czcionka sabon)))

(defrule wniosek-garamond
   (odpowiedz kocha-garamonda tak) (odpowiedz wieksze-oko nie)
   => (assert (czcionka garamond)))

(defrule wniosek-optima
   (odpowiedz rodzaj-projektu ksiazka) (odpowiedz chce-bezszeryfowa tak)
   => (assert (czcionka optima)))

(defrule wniosek-joanna
   (odpowiedz opinia-o-gillu dobrze)
   => (assert (czcionka joanna)))

(defrule wniosek-baskerville
   (odpowiedz opinia-o-gillu zle) (odpowiedz formy-humanistyczne nie)
   => (assert (czcionka baskerville)))

(defrule wniosek-ff-scala
   (odpowiedz formy-humanistyczne tak) (odpowiedz ser gouda)
   => (assert (czcionka ff-scala)))

(defrule wniosek-syntax
   (odpowiedz formy-humanistyczne tak) (odpowiedz ser ementaler)
   => (assert (czcionka syntax)))
