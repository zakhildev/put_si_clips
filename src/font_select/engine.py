from pathlib import Path
import clips

KB_PATH = Path(__file__).parent / "fonts.clp" # Ścieżka do pliku z bazą wiedzy (Knowledge Base)

class Engine:
  def __init__(self, kb: Path = KB_PATH):
    self.env = clips.Environment()
    self.env.load(str(kb))
    self.env.reset()

  # Odczyt przez eval zwraca zwykłe wartości
  def next_question(self):
    """Uruchamia wnioskowanie; zwraca oczekujące pytanie (id, type, options) lub None."""
    self.env.run()
    q = self.env.eval(
      "(do-for-fact ((?q pytanie)) TRUE"
      " (create$ ?q:id ?q:typ (length$ ?q:opcje) (expand$ ?q:opcje)))"
    )
    if not isinstance(q, tuple):
      return None
    qid, qtype, n, *options = [str(x) for x in q]
    return qid, qtype, options[: int(n)]

  def answer(self, question_id: str, value: str) -> None:
    self.env.assert_string(f"(odpowiedz {question_id} {value})")

  def fonts(self) -> list[str]:
    self.env.run()
    out = self.env.eval("(find-all-facts ((?f czcionka)) TRUE)")
    return [str(f[0]) for f in out] # type: ignore
