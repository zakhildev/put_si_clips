# font-select

System ekspercki w CLIPS wybierający czcionkę na podstawie dialogu z użytkownikiem (flowchart „So You Need a Typeface”). Projekt zaliczeniowy z SI.

## Autorzy

- Piotr Blecharski 164306
- Wiktor Pawlak 164XXX

## Wersje narzędzi

- Python 3.14.4
- clipspy 1.0.6 (wbudowany CLIPS 6.4.2)
- menedżer pakietów: uv 0.13.15 (alternatywnie pip)

## Uruchomienie

Przez uv:

```bash
uv sync
uv run font-select
```

Przez pip (wersje pakietów z `requirements.txt`):

```bash
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt -e .
.venv/bin/font-select
```

Na Ubuntu/Debianie `python3 -m venv` wymaga pakietu `python3-venv`, a okienko (tkinter) pakietu `python3-tk`. Na Windowsie zamiast `.venv/bin/` użyj `.venv\Scripts\`.

`font-select` otwiera okienko (tkinter). Wersja tekstowa w terminalu: `font-select-cli`.

Obsługa okienka: kliknij odpowiedź albo wciśnij jej numer (1–9). Esc lub Backspace cofa o jedno pytanie.

## Struktura

- `src/font_select/resources/clips/fonts.clp`: baza wiedzy, plik wsadowy CLIPS: części wspólne i ładowanie gałęzi
- `src/font_select/resources/clips/book.clp`, `infographic.clp`, `newspaper.clp`, `invitation.clp`, `logo.clp`: gałęzie flowchartu (reguły pytań i reguły-wnioski)
- `src/font_select/engine.py`: sterowanie wnioskowaniem (bez wiedzy dziedzinowej)
- `src/font_select/gui.py`: interfejs okienkowy w tkinterze; pytania i opcje bierze z CLIPS-a, teksty z `pl.json`
- `src/font_select/__init__.py`: interfejs tekstowy (`font-select-cli`)
- `src/font_select/resources/pl.json`: teksty pytań, opcji i nazw czcionek (klucze symboliczne zgodne z CLIPS)
- `scripts/sprawdz_wymagania.py`: automatyczna kontrola zgodności z wymaganiami
