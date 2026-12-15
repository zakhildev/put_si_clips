import json
from pathlib import Path

from .engine import Engine


def main() -> None:
  """Tekstowy interfejs na czas PoC (docelowo GUI)."""
  res = json.loads((Path(__file__).parent / "resources" / "pl.json").read_text("utf-8"))
  engine = Engine()
  while (q := engine.next_question()) is not None:
    qid, _, options = q
    meta = res["pytania"][qid]
    print(f"\n{meta['tekst']}")
    for i, opt in enumerate(options, 1):
      print(f"  {i}. {meta['opcje'][opt]}")
    while True:
      raw = input("> ").strip()
      if raw.isdigit() and 1 <= int(raw) <= len(options):
        engine.answer(qid, options[int(raw) - 1])
        break
      print("Podaj numer odpowiedzi.")
  fonts = engine.fonts()
  if fonts:
    print(f"\n{res['interfejs']['wynik']}: " + ", ".join(res["czcionki"][f] for f in fonts))
  else:
    print(f"\n{res['interfejs']['brak-wyniku']}")
