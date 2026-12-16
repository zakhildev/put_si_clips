import json
from pathlib import Path

from .engine import Engine


def main() -> None:
  """Tekstowy interfejs na czas PoC (docelowo GUI)."""
  res = json.loads((Path(__file__).parent / "resources" / "en.json").read_text("utf-8"))
  engine = Engine()
  while (q := engine.next_question()) is not None:
    qid, _, options = q
    meta = res["questions"][qid]
    print(f"\n{meta['text']}")
    for i, opt in enumerate(options, 1):
      print(f"  {i}. {meta['options'][opt]}")
    while True:
      raw = input("> ").strip()
      if raw.isdigit() and 1 <= int(raw) <= len(options):
        engine.answer(qid, options[int(raw) - 1])
        break
      print("Enter the number of an answer.")
  fonts = engine.fonts()
  if fonts:
    print(f"\n{res['interface']['result']}: " + ", ".join(res["typefaces"][f] for f in fonts))
  else:
    print(f"\n{res['interface']['no-result']}")
