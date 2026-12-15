# Szczegółowy opis wymagań projektu

## Modularny charakter projektu
- **separacja wiedzy oraz danych przedmiotowymi od sterowania i interfejsu**: Kryterium projektowe bardzo istotne dla systemów z bazą wiedzy dziedzinowej. Oznacza między innymi, że dane przedmiotowe nie mogą znaleźć się w warstwie interfejsu aplikacji. Wymaganie to – obok oczywistego w tym projekcie założenia, iż baza wiedzy jest oddzielona od sterowania - gwarantuje wyraźny podział systemu eksperckiego na trzy główne komponenty: GUI, mechanizm wnioskowania, bazę wiedzy. W praktyce powoduje, że wszelkie klasy i typy obiektów przedmiotowych (również wyliczeniowe, zawierające takie informacje czy też napisy) powinny się znaleźć w kodzie plików *.clp a nie w kodzie języka interfejsu GUI np.Javy czy też Pythona. 
- **dodatkowe pliki zasobowe poza kodem bazy wiedzy i poza językiem interfejsu**: Jeżeli wśród elementów systemu wyróżniono także dodatkowe pliki, zawierające takie dane jak obrazy graficzne, zbiory multimedialne czy też dane niezbędne do uruchamiania aplikacji w różnych wersjach językowych, to powinny być one zdefiniowane poza kodem natywnym języka interfejsu i poza bazą wiedzy, zazwyczaj w zbiorach o innym formacie, umożliwiającym prostą edycję poza środowiskiem programowania (np.JSON,XML,YAML itp.). 
- naruszenie tych wymagań - **utrata do 50% punktów**.

## Ograniczone wykorzystywanie faktów sterujących
- Fakty sterujące to ta część „faktów”, która tworzona jest sztucznie jedynie w celu narzucenia bardzo ścisłej kontroli przebiegowi procesu wnioskowania. Fakty takie w rzeczywistości nie zawierają żadnych danych z dziedziny, pochodzących od użytkownika albo z procesu przetwarzania tych danych (choć mogą tak wyglądać ze względu na dobrane nazewnictwo), lecz służą jedynie uzyskaniu wybranej i z góry określonej ścieżki wnioskowania albo jej kontroli z obawy o "zejście z właściwej ścieżki" przez system wnioskowania
- niekiedy stosowanie takich faktów jest dopuszczalne, ale tylko tam gdzie twórca systemu zamierza wyróżnić pewne fazy/etapy/grupy reguł w procesie wnioskowania (np. zbieranie kilku koniecznych na początku faktów o użytkowniku zanim przejdzie do kolejnych etapów przetwarzania)
- naruszenie tych wymagań - **utrata do 20% punktów**.

## Obecność kontekstu w regułach podczas dialogu z użytkownikiem
- Przebieg dialogu z użytkownikiem powinien odzwierciedlać naturę procesu decyzyjnego, który opiera się na **poszukiwaniu rozwiązania** w pewnej przestrzeni, a nie jego ewaluacji/wyliczaniu drogą znanego z góry algorytmu. W dialogu powinny być zatem zawsze uwzględniane dotychczas uzyskane od użytkownika fakty (choć niekoniecznie wszystkie), gdyż właśnie w ten sposób w systemie regułowym realizujemy wieloetapowy proces dochodzenia do wniosków końcowych różnymi ścieżkami (a nie sekwencyjnym wykonywaniem kroków pewnego ustalonego algorytmu!)
- **Reguły**, które odpowiadają za generowanie pytań **powinny** w części warunkowej **korzystać ze zgromadzonych** już w pamięci roboczej **faktów przedmiotowych** w celu ustalenia czy zachodzi sytuacja, w której można postawić następne pytanie  użytkownikowi albo podać już znalezione rozwiązanie
- System **nie może działać w oparciu o ściśle uporządkowaną jedną sekwencję zapytań**, w której przejście od jednego pytania do drugiego jest zrealizowane "na sztywno" w sposób z góry ustalony - na podobieństwo ciągu instrukcji w innych językach programowania - nie można również w tym celu nadużywać priorytetów numerycznych reguł (atrybut salience)
- naruszenie tych wymagań - **utrata do 20% punktów**.

## Spójność i konsekwencja w reprezentacji danych przedmiotowych
- **niezmienność postaci czy formy reprezentacji danych przedmiotowych**: w trakcie przetwarzania, przechowywania i komunikacji na styku interfejs_GUI<=>baza_wiedzy dane nie mogą zmieniać swej postaci czy też formy reprezentacji w sposób uniemożliwiających ich jednoznaczną identyfikację i właściwą interpretację, czyli taką jaka wynika z treści pytań stawianych użytkownikowi i wybieranych przez niego odpowiedzi
- **czytelne nazw klas i obiektów**, pojawiających się w kodzie bazy wiedzy (zwłaszcza wartości opcji wyboru prezentowanych użytkownikowi) oraz zachowanie ich pierwotnego typu (oryginalne w danej dziedzinie wartości symboliczne pozostają w bazie wiedzy symbolicznymi, numeryczne – numerycznymi itd.)
- **dodatkowe pliki zasobowe z takimi danymi**, również muszą spełniać to założenie w stopniu umożliwiającym jednoznaczne powiązanie ich zawartości z danymi przedmiotowymi w regułach. Przykładowo, pliki zasobowe, zawierające pełną treść pytań i odpowiedzi prezentowanych użytkownikowi (ze względu na ich obszerność zapisane właśnie w tych plikach) mogą mieć reprezentację "skróconą" w bazie reguł, ale nadal powinna być ona symboliczna i w miarę możliwości czytelna; pliki takie wykorzystywać może wtedy zarówno warstwa GUI realizowana w języku natywnym aplikacji, jak i warstwa wnioskowania realizowana w CLIPSie
- naruszenie wymagań - **utrata do 20% punktów**.

## Decyzje przedmiotowe tylko w warunkach reguł
- Wszelkie dane przedmiotowe, których wartość ma znaczenie dla przebiegu procesu wnioskowania powinny być sprawdzane w regułach bazy wiedzy **wyłącznie w ich części warunkowej**
- **Zakaz stosowania konstrukcji sterujących do przetwarzania danych przedmiotowych**: w części wykonawczej/decyzyjnej reguły nie mogą pojawić się instrukcje takie jak instrukcja warunkowa `(if ... then ... else)` czy inne  (np. pętla `(while...)` albo `(loop-for-count ...)`, zawsze wykonująca się tylko raz), operujące na danych przedmiotowych w sposób, mający wpływ na przebieg procesu wnioskowania
- Zalecenie, to nie dotyczy innych rodzajów danych (pozaprzedmiotowych), które mogą być w ten sposób przetwarzane w akcjach reguł
- Naruszenie tych wymagań - **utrata do 50% punktów**

## Rozwiązania końcowe to nie statyczne dane
- **Rozwiązania końcowe** (konkluzje/decyzje końcowe) powinny być zawsze reprezentowane **w postać reguł** produkcji lub też powinny być dopiero konstruowane w trakcie wnioskowania (jak np. w systemach planowania tras poprzez dokładanie fragmentów cząstkowych do rozwiązania),
- Rozwiązania, które otrzymujemy w momencie zakończenia procesu wnioskowania **nie mogą** być reprezentowane w bazie wiedzy **w postaci statycznych faktów** (utworzonych już w stanie początkowym procesu wnioskowania),
- Do końcowej konkluzji należy dojść na drodze **przeszukiwania opartego na regułach** w trakcie kontekstowego dialogu z użytkownikiem,
- **Zakaz stosowania mechanizmów selekcji i projekcji** rozwiązań z pewnych przyjętych a priori zbiorów faktów początkowych, dobieranych jedynie na podstawie wartości ich atrybutów/cech podanych przez użytkownika - taki sposób ich uzyskiwania oznaczałby, iż korzystamy z mechanizmów "zapytań" właściwych raczej systemom baz danych a nie systemom z bazą wiedzy, a to nie może być przedmiotem projektów w dziedzinie takiej jak sztuczna inteligencja (przynajmniej naszych ;),
- Naruszenie tych wymagań - **projekt do poprawy!**

## Właściwa i naturalna forma wyboru odpowiedzi przez użytkownika na poziomie interfejsu
- Forma odpowiedzi udzielanych przez użytkownika w trakcie dialogu powinna wynikać z natury przedmiotu pytania a nie z ograniczeń narzuconych sztucznie przez założenia przyjęte a priori (często wtedy błędnie!) przy projektowaniu aplikacji; w interfejsie powinny być zatem obecne zarówno opcje jednokrotnego, jak i wielokrotnego wyboru, o ile wymaga tego charakter pytania (a właściwie charakter udzielanych na nie odpowiedzi),
- Należy **unikać rozwijanych list**, gdyż ich zastosowanie jest uzasadnione tylko w przypadku bardzo dużej liczby możliwych wartości do wyboru (rzędu kilkudziesięciu),
- Naruszenie tych wymagań - **utrata do 20% punktów**

## Czas przeznaczony na realizację zadania
2 tygodnie (każdy kolejny rozpoczęty tydzień spóźnienia - **utrata 25% punktów**).

## Forma prezentacji projektu
- Gotowy projekt zawsze w postaci źródłowej, jak i skompilowane pliki wykonywalne
- Można przesłać na skrzynką mailową prowadzącego, ale należy koniecznie zaszyfrować  nazwy plików (jeśli to ZIP) oraz  zabezpieczyć plik hasłem, bo w przeciwnym przypadku zastanie on zablokowany przez bramki sieciowe naszej uczelni - najlepiej użyć innego formatu niż ZIP
- albo przekazać link do odpowiedniego repozytorium np. GitHub'a **(preferowana forma dostarczania projektu!)**
- W pliku `README.md` należy podać autorów projektu, wersję wykorzystywanego kompilatora oraz SDK/JDK czy też wersję kluczowych bibliotek wykorzystanych w projekcie (dla Javy: koniecznie wersja JDK oraz wersja CLIPSJNI, dla Pythona: koniecznie plik requirements.txt)