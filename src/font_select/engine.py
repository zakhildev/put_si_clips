import contextlib
from pathlib import Path
import clips

KB_PATH = Path(__file__).parent / "resources/clips/fonts.clp" # Ścieżka do pliku z bazą wiedzy (Knowledge Base)

class _ErrorCollector(clips.Router):
  """Zbiera komunikaty błędów CLIPS; batch* sam nie zgłasza błędów w ładowanych plikach."""
  def __init__(self):
    super().__init__("font-select-errors", 50)
    self.messages: list[str] = []

  def query(self, name: str) -> bool:
    return name == "stderr"

  def write(self, name: str, message: str) -> None:
    self.messages.append(message)
    self.share_message(name, message)

class Engine:
  def __init__(self, kb: Path = KB_PATH):
    self.env = clips.Environment()
    errors = _ErrorCollector()
    self.env.add_router(errors)
    # fonts.clp to plik wsadowy z (load* ...); ścieżki liczą się od bieżącego katalogu
    with contextlib.chdir(kb.parent):
      self.env.batch_star(kb.name)
    errors.delete()
    if errors.messages:
      raise RuntimeError(f"Błąd w bazie wiedzy {kb.name}:\n" + "".join(errors.messages))
    self.env.reset()

  # Odczyt przez eval zwraca zwykłe wartości
  def next_question(self):
    """Uruchamia wnioskowanie; zwraca oczekujące pytanie (id, type, options) lub None."""
    self.env.run()
    q = self.env.eval(
      "(do-for-fact ((?q question)) TRUE"
      " (create$ ?q:id ?q:type (length$ ?q:options) (expand$ ?q:options)))"
    )
    if not isinstance(q, tuple):
      return None
    qid, qtype, n, *options = [str(x) for x in q]
    return qid, qtype, options[: int(n)]

  def answer(self, question_id: str, value: str) -> None:
    self.env.assert_string(f"(answer {question_id} {value})")

  def fonts(self) -> list[str]:
    self.env.run()
    out = self.env.eval("(find-all-facts ((?f typeface)) TRUE)")
    return [str(f[0]) for f in out] # type: ignore
