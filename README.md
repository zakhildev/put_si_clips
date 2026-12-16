# font-select

System ekspercki w CLIPS wybierający czcionkę na podstawie dialogu z użytkownikiem (flowchart „So You Need a Typeface”). Projekt zaliczeniowy z SI.

## Autorzy

- Piotr Blecharski 164306
- Wiktor Pawlak 164001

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

## Wersja wykonywalna

Gotowe pliki są w zakładce **Releases** repozytorium; nie wymagają instalacji Pythona:

- `font-select-windows.exe`: Windows x64
- `font-select-linux`: Linux x86_64 (po pobraniu: `chmod +x font-select-linux`)
- `font_select-*.whl`: paczka dla dowolnego systemu z Pythonem 3.14 (`pip install font_select-*.whl`, potem `font-select`)

Buduje je GitHub Actions (`.github/workflows/build.yml`, PyInstaller 6.22.3): każdy push na `master` tworzy nowy release, a push na inny branch zapisuje pliki tylko jako artefakty przebiegu workflow.

## Struktura

- `src/font_select/resources/clips/fonts.clp`: baza wiedzy, plik wsadowy CLIPS: części wspólne i ładowanie gałęzi
- `src/font_select/resources/clips/book.clp`, `infographic.clp`, `newspaper.clp`, `invitation.clp`, `logo.clp`: gałęzie flowchartu (reguły pytań i reguły-wnioski)
- `src/font_select/engine.py`: sterowanie wnioskowaniem (bez wiedzy dziedzinowej)
- `src/font_select/gui.py`: interfejs okienkowy w tkinterze; pytania i opcje bierze z CLIPS-a, teksty z `en.json`
- `src/font_select/__init__.py`: interfejs tekstowy (`font-select-cli`)
- `src/font_select/resources/en.json`: teksty pytań, opcji i nazw czcionek w oryginalnym, angielskim brzmieniu z flowchartu (klucze symboliczne zgodne z CLIPS)
