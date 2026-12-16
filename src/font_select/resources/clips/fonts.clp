;;; Baza wiedzy: wybór czcionki. Plik wsadowy: definiuje części wspólne
;;; i ładuje gałęzie flowchartu z osobnych plików.
;;; Fakty dziedzinowe: (odpowiedz <temat> <wartość>), wnioski: (czcionka <nazwa>).
;;; Pytania są generowane przez reguły, na podstawie wcześniejszych odpowiedzi.
;;; Uruchamiać przez (batch* "fonts.clp") z katalogu tego pliku,
;;; bo ścieżki w (load* ...) liczą się od bieżącego katalogu.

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

;;; ---------- Gałęzie flowchartu ----------

(load* "book.clp")
(load* "infographic.clp")
(load* "newspaper.clp")
(load* "invitation.clp")
(load* "logo.clp")
