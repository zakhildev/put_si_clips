"""Uruchomienie GUI: python -m font_select. Także punkt wejścia pliku wykonywalnego (PyInstaller).

Importy bezwzględne, bo PyInstaller uruchamia ten plik jako skrypt, a nie jako część pakietu.
"""
import sys

if "--smoke-test" in sys.argv:
  # Test spakowanej aplikacji w CI, bez okna: baza wiedzy się ładuje i zwraca pierwsze pytanie,
  # a biblioteka Tcl/Tk została dołączona.
  import tkinter
  from font_select.engine import Engine
  tkinter.Tcl()
  sys.exit(0 if Engine().next_question() is not None else 1)

from font_select.gui import main

main()
