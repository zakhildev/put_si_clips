;;; Gałąź "Newspaper" flowchartu (rodzaj-projektu gazeta): pytania i wnioski.
;;; Ładowana z fonts.clp; korzysta z szablonu pytanie zdefiniowanego tam.
;;; Trzy podgałęzie: krój tekstowy, nagłówkowy (display) i kombinacja obu.
;;; Ścieżka kombinacja -> Spiekermann NIE -> Holandia NIE kończy się bez czcionki
;;; ("Get out of my flowchart!").

;;; ---------- Pytania ----------

(defrule pytaj-rodzaj-kroju
   (odpowiedz rodzaj-projektu gazeta)
   (not (odpowiedz rodzaj-kroju ?))
   (not (pytanie (id rodzaj-kroju)))
   =>
   (assert (pytanie (id rodzaj-kroju) (typ jednokrotny)
                     (opcje tekstowy naglowkowy kombinacja))))

;;; --- Krój tekstowy ---

(defrule pytaj-zarzucaja-nude
   (odpowiedz rodzaj-kroju tekstowy)
   (not (odpowiedz zarzucaja-nude ?))
   (not (pytanie (id zarzucaja-nude)))
   =>
   (assert (pytanie (id zarzucaja-nude) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-mocno-eksploatowana
   (odpowiedz rodzaj-kroju tekstowy)
   (odpowiedz zarzucaja-nude nie)
   (not (odpowiedz mocno-eksploatowana ?))
   (not (pytanie (id mocno-eksploatowana)))
   =>
   (assert (pytanie (id mocno-eksploatowana) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-nagradzana
   (odpowiedz mocno-eksploatowana nie)
   (not (odpowiedz nagradzana ?))
   (not (pytanie (id nagradzana)))
   =>
   (assert (pytanie (id nagradzana) (typ jednokrotny) (opcje dobrze zle))))

;;; --- Krój nagłówkowy ---

(defrule pytaj-tradycyjna
   (odpowiedz rodzaj-kroju naglowkowy)
   (not (odpowiedz tradycyjna ?))
   (not (pytanie (id tradycyjna)))
   =>
   (assert (pytanie (id tradycyjna) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-szwajcarska
   (odpowiedz rodzaj-kroju naglowkowy)
   (odpowiedz tradycyjna tak)
   (not (odpowiedz szwajcarska ?))
   (not (pytanie (id szwajcarska)))
   =>
   (assert (pytanie (id szwajcarska) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-wiek
   (odpowiedz tradycyjna tak)
   (odpowiedz szwajcarska nie)
   (not (odpowiedz wiek ?))
   (not (pytanie (id wiek)))
   =>
   (assert (pytanie (id wiek) (typ jednokrotny) (opcje nowa stara))))

(defrule pytaj-nowoczesna-prosta
   (odpowiedz rodzaj-kroju naglowkowy)
   (odpowiedz tradycyjna nie)
   (not (odpowiedz nowoczesna-prosta ?))
   (not (pytanie (id nowoczesna-prosta)))
   =>
   (assert (pytanie (id nowoczesna-prosta) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-lata-dziewiecdziesiate
   (odpowiedz tradycyjna nie)
   (odpowiedz nowoczesna-prosta nie)
   (not (odpowiedz lata-dziewiecdziesiate ?))
   (not (pytanie (id lata-dziewiecdziesiate)))
   =>
   (assert (pytanie (id lata-dziewiecdziesiate) (typ jednokrotny) (opcje tak nie))))

;;; --- Kombinacja ---

(defrule pytaj-spiekermann-ma-racje
   (odpowiedz rodzaj-kroju kombinacja)
   (not (odpowiedz spiekermann-ma-racje ?))
   (not (pytanie (id spiekermann-ma-racje)))
   =>
   (assert (pytanie (id spiekermann-ma-racje) (typ jednokrotny) (opcje tak nie))))

(defrule pytaj-holandia-ladna
   (odpowiedz rodzaj-kroju kombinacja)
   (odpowiedz spiekermann-ma-racje nie)
   (not (odpowiedz holandia-ladna ?))
   (not (pytanie (id holandia-ladna)))
   =>
   (assert (pytanie (id holandia-ladna) (typ jednokrotny) (opcje tak nie))))

;;; Na flowcharcie to stwierdzenie ma tylko odpowiedź OK.
(defrule pytaj-kolczaste-szeryfy
   (odpowiedz spiekermann-ma-racje nie)
   (odpowiedz holandia-ladna tak)
   (not (odpowiedz kolczaste-szeryfy ?))
   (not (pytanie (id kolczaste-szeryfy)))
   =>
   (assert (pytanie (id kolczaste-szeryfy) (typ jednokrotny) (opcje ok))))

;;; ---------- Rozwiązania (każda czcionka = wniosek reguły) ----------
;;; Helvetica i Arnhem mają kilka ścieżek: osobna reguła na każdą ścieżkę.

(defrule wniosek-times
   (odpowiedz rodzaj-kroju tekstowy) (odpowiedz zarzucaja-nude tak)
   => (assert (czcionka times)))

(defrule wniosek-miller
   (odpowiedz zarzucaja-nude nie) (odpowiedz mocno-eksploatowana tak)
   => (assert (czcionka miller)))

(defrule wniosek-proforma
   (odpowiedz mocno-eksploatowana nie) (odpowiedz nagradzana dobrze)
   => (assert (czcionka proforma)))

(defrule wniosek-arnhem-nagradzana
   (odpowiedz mocno-eksploatowana nie) (odpowiedz nagradzana zle)
   => (assert (czcionka arnhem)))

(defrule wniosek-helvetica-szwajcarska
   (odpowiedz tradycyjna tak) (odpowiedz szwajcarska tak)
   => (assert (czcionka helvetica)))

(defrule wniosek-interstate
   (odpowiedz szwajcarska nie) (odpowiedz wiek nowa)
   => (assert (czcionka interstate)))

(defrule wniosek-franklin-gothic
   (odpowiedz szwajcarska nie) (odpowiedz wiek stara)
   => (assert (czcionka franklin-gothic)))

(defrule wniosek-gotham
   (odpowiedz tradycyjna nie) (odpowiedz nowoczesna-prosta tak)
   => (assert (czcionka gotham)))

(defrule wniosek-helvetica-lata-dziewiecdziesiate
   (odpowiedz nowoczesna-prosta nie) (odpowiedz lata-dziewiecdziesiate tak)
   => (assert (czcionka helvetica)))

(defrule wniosek-ff-meta
   (odpowiedz nowoczesna-prosta nie) (odpowiedz lata-dziewiecdziesiate nie)
   => (assert (czcionka ff-meta)))

(defrule wniosek-arnhem-spiekermann
   (odpowiedz rodzaj-kroju kombinacja) (odpowiedz spiekermann-ma-racje tak)
   => (assert (czcionka arnhem)))

(defrule wniosek-swift
   (odpowiedz holandia-ladna tak) (odpowiedz kolczaste-szeryfy ok)
   => (assert (czcionka swift)))
