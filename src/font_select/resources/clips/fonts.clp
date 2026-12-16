;;; Baza wiedzy: wybór czcionki. Plik wsadowy: definiuje części wspólne
;;; i ładuje gałęzie flowchartu z osobnych plików.
;;; Fakty dziedzinowe: (answer <pytanie> <wartość>), wnioski: (typeface <nazwa>).
;;; Nazwy pytań i odpowiedzi odpowiadają angielskim tekstom flowchartu.
;;; Pytania są generowane przez reguły, na podstawie wcześniejszych odpowiedzi.
;;; Uruchamiać przez (batch* "fonts.clp") z katalogu tego pliku,
;;; bo ścieżki w (load* ...) liczą się od bieżącego katalogu.

(deftemplate question
   (slot id)
   (slot type (allowed-symbols single multiple))
   (multislot options))

;;; ---------- Pytania ----------

(defrule question-answered
   ?q <- (question (id ?id))
   (answer ?id ?)
   =>
   (retract ?q))

(defrule ask-project-kind
   (not (answer project-kind ?))
   (not (question (id project-kind)))
   =>
   (assert (question (id project-kind) (type single)
                     (options book infographic newspaper invitation logo))))

;;; ---------- Gałęzie flowchartu ----------

(load* "book.clp")
(load* "infographic.clp")
(load* "newspaper.clp")
(load* "invitation.clp")
(load* "logo.clp")
