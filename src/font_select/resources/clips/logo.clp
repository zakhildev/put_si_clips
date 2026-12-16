;;; Gałąź "Logo" flowchartu (rodzaj-projektu logo): pytania i wnioski.
;;; Ładowana z fonts.clp; korzysta z szablonu pytanie zdefiniowanego tam.
;;; Dwie podgałęzie: pismo bezszeryfowe i szeryfowe.

;;; ---------- Pytania ----------

(defrule pytaj-rodzaj-pisma
   (odpowiedz rodzaj-projektu logo)
   (not (odpowiedz rodzaj-pisma ?))
   (not (pytanie (id rodzaj-pisma)))
   =>
   (assert (pytanie (id rodzaj-pisma) (typ jednokrotny) (opcje bezszeryfowe szeryfowe))))

;;; --- Bezszeryfowe ---

(defrule pytaj-geometryczne
   (odpowiedz rodzaj-pisma bezszeryfowe)
   (not (odpowiedz geometryczne ?))
   (not (pytanie (id geometryczne)))
   =>
   (assert (pytanie (id geometryczne) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-lubi-future
   (odpowiedz rodzaj-pisma bezszeryfowe)
   (odpowiedz geometryczne tak)
   (not (odpowiedz lubi-future ?))
   (not (pytanie (id lubi-future)))
   =>
   (assert (pytanie (id lubi-future) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-neogroteska
   (odpowiedz rodzaj-pisma bezszeryfowe)
   (odpowiedz geometryczne nie)
   (not (odpowiedz neogroteska ?))
   (not (pytanie (id neogroteska)))
   =>
   (assert (pytanie (id neogroteska) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-filmy-science-fiction
   (odpowiedz geometryczne nie)
   (odpowiedz neogroteska tak)
   (not (odpowiedz filmy-science-fiction ?))
   (not (pytanie (id filmy-science-fiction)))
   =>
   (assert (pytanie (id filmy-science-fiction) (typ jednokrotny) (opcje dobrze zle))))

(defrule pytaj-cos-humanistycznego
   (odpowiedz geometryczne nie)
   (odpowiedz neogroteska nie)
   (not (odpowiedz cos-humanistycznego ?))
   (not (pytanie (id cos-humanistycznego)))
   =>
   (assert (pytanie (id cos-humanistycznego) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-wyglad-adobe
   (odpowiedz neogroteska nie)
   (odpowiedz cos-humanistycznego tak)
   (not (odpowiedz wyglad-adobe ?))
   (not (pytanie (id wyglad-adobe)))
   =>
   (assert (pytanie (id wyglad-adobe) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-cos-klasycznego
   (odpowiedz neogroteska nie)
   (odpowiedz cos-humanistycznego nie)
   (not (odpowiedz cos-klasycznego ?))
   (not (pytanie (id cos-klasycznego)))
   =>
   (assert (pytanie (id cos-klasycznego) (typ jednokrotny) (opcje tak nie))))

;;; Na flowcharcie to stwierdzenie ma tylko odpowiedź OK.
(defrule pytaj-tylko-dekoracyjne
   (odpowiedz cos-humanistycznego nie)
   (odpowiedz cos-klasycznego nie)
   (not (odpowiedz tylko-dekoracyjne ?))
   (not (pytanie (id tylko-dekoracyjne)))
   =>
   (assert (pytanie (id tylko-dekoracyjne) (typ jednokrotny) (opcje ok))))

;;; --- Szeryfowe ---

(defrule pytaj-pol-szeryfowe
   (odpowiedz rodzaj-pisma szeryfowe)
   (not (odpowiedz pol-szeryfowe ?))
   (not (pytanie (id pol-szeryfowe)))
   =>
   (assert (pytanie (id pol-szeryfowe) (typ jednokrotny) (opcje dobrze zle))))

(defrule pytaj-nowa-z-szeryfami-i-bez
   (odpowiedz rodzaj-pisma szeryfowe)
   (odpowiedz pol-szeryfowe zle)
   (not (odpowiedz nowa-z-szeryfami-i-bez ?))
   (not (pytanie (id nowa-z-szeryfami-i-bez)))
   =>
   (assert (pytanie (id nowa-z-szeryfami-i-bez) (typ jednokrotny) (opcje dobrze zle))))

(defrule pytaj-wloska-restauracja
   (odpowiedz pol-szeryfowe zle)
   (odpowiedz nowa-z-szeryfami-i-bez zle)
   (not (odpowiedz wloska-restauracja ?))
   (not (pytanie (id wloska-restauracja)))
   =>
   (assert (pytanie (id wloska-restauracja) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-korespondencja-biurowa
   (odpowiedz nowa-z-szeryfami-i-bez zle)
   (odpowiedz wloska-restauracja nie)
   (not (odpowiedz korespondencja-biurowa ?))
   (not (pytanie (id korespondencja-biurowa)))
   =>
   (assert (pytanie (id korespondencja-biurowa) (typ jednokrotny) (opcje tak nie))))

;;; Na flowcharcie to stwierdzenie ma tylko odpowiedź OK.
(defrule pytaj-klasyk-czeka
   (odpowiedz wloska-restauracja nie)
   (odpowiedz korespondencja-biurowa nie)
   (not (odpowiedz klasyk-czeka ?))
   (not (pytanie (id klasyk-czeka)))
   =>
   (assert (pytanie (id klasyk-czeka) (typ jednokrotny) (opcje ok))))

;;; ---------- Rozwiązania (każda czcionka = wniosek reguły) ----------
;;; Helvetica i Bodoni mają też ścieżki w innych gałęziach: osobna reguła na każdą ścieżkę.

(defrule wniosek-futura
   (odpowiedz geometryczne tak) (odpowiedz lubi-future tak)
   => (assert (czcionka futura)))

(defrule wniosek-metro
   (odpowiedz geometryczne tak) (odpowiedz lubi-future nie)
   => (assert (czcionka metro)))

(defrule wniosek-eurostile
   (odpowiedz neogroteska tak) (odpowiedz filmy-science-fiction dobrze)
   => (assert (czcionka eurostile)))

(defrule wniosek-helvetica-science-fiction
   (odpowiedz neogroteska tak) (odpowiedz filmy-science-fiction zle)
   => (assert (czcionka helvetica)))

(defrule wniosek-myriad
   (odpowiedz cos-humanistycznego tak) (odpowiedz wyglad-adobe tak)
   => (assert (czcionka myriad)))

(defrule wniosek-frutiger
   (odpowiedz cos-humanistycznego tak) (odpowiedz wyglad-adobe nie)
   => (assert (czcionka frutiger)))

(defrule wniosek-akzidenz-grotesk
   (odpowiedz cos-humanistycznego nie) (odpowiedz cos-klasycznego tak)
   => (assert (czcionka akzidenz-grotesk)))

(defrule wniosek-peignot
   (odpowiedz cos-klasycznego nie) (odpowiedz tylko-dekoracyjne ok)
   => (assert (czcionka peignot)))

(defrule wniosek-rotis
   (odpowiedz rodzaj-pisma szeryfowe) (odpowiedz pol-szeryfowe dobrze)
   => (assert (czcionka rotis)))

(defrule wniosek-fedra
   (odpowiedz pol-szeryfowe zle) (odpowiedz nowa-z-szeryfami-i-bez dobrze)
   => (assert (czcionka fedra)))

(defrule wniosek-bodoni-wloska-restauracja
   (odpowiedz nowa-z-szeryfami-i-bez zle) (odpowiedz wloska-restauracja tak)
   => (assert (czcionka bodoni)))

(defrule wniosek-lexicon
   (odpowiedz wloska-restauracja nie) (odpowiedz korespondencja-biurowa tak)
   => (assert (czcionka lexicon)))

(defrule wniosek-palatino
   (odpowiedz korespondencja-biurowa nie) (odpowiedz klasyk-czeka ok)
   => (assert (czcionka palatino)))
