"""Interfejs okienkowy (tkinter).

Nie zawiera wiedzy dziedzinowej: pytania, ich typ i dopuszczalne odpowiedzi
przychodzą z CLIPS-a (Engine), a teksty do wyświetlenia z resources/en.json.
"""
import json
import tkinter as tk
import tkinter.font as tkfont
from pathlib import Path

from .engine import Engine

RES_PATH = Path(__file__).parent / "resources" / "en.json"

# Paleta: ciepły papier, biała karta, prawie czarny tusz
BG = "#F3F0E9"
CARD = "#FFFFFF"
BORDER = "#E2DDD2"
INK = "#1D1D1B"
INK_HOVER = "#3A3A37"
MUTED = "#8C877C"
CHIP = "#F3F0E9"
CHIP_HOVER = "#E7E2D6"

UI_FAMILIES = ("Segoe UI", "Helvetica Neue", "Inter", "Cantarell", "DejaVu Sans")


class Chip(tk.Label):
  """Płaski przycisk-etykieta z efektem najechania i stanem zaznaczenia."""

  def __init__(self, master, text, command, font, primary=False):
    self.primary = primary
    self.selected = False
    super().__init__(master, text=text, font=font, padx=20, pady=10, cursor="hand2", bd=0)
    self.command = command
    self._paint(hover=False)
    self.bind("<Enter>", lambda _: self._paint(hover=True))
    self.bind("<Leave>", lambda _: self._paint(hover=False))
    self.bind("<Button-1>", lambda _: self.command())

  def set_selected(self, value: bool) -> None:
    self.selected = value
    self._paint(hover=False)

  def _paint(self, hover: bool) -> None:
    if self.primary or self.selected:
      self.configure(bg=INK_HOVER if hover else INK, fg=CARD)
    else:
      self.configure(bg=CHIP_HOVER if hover else CHIP, fg=INK)


class App:
  MAX_PER_ROW = 3

  def __init__(self, root: tk.Tk):
    self.root = root
    res = json.loads(RES_PATH.read_text("utf-8"))
    self.questions = res["questions"]
    self.font_names = res["typefaces"]
    self.ui = res["interface"]
    self.history: list[tuple[str, list[str]]] = []  # (id pytania, wybrane odpowiedzi)
    self.engine: Engine
    self.key_actions: list = []

    family = next((f for f in UI_FAMILIES if f in tkfont.families()), "TkDefaultFont")
    self.installed = {f.lower(): f for f in tkfont.families()}
    self.f_kicker = tkfont.Font(family=family, size=9, weight="bold")
    self.f_question = tkfont.Font(family=family, size=17)
    self.f_chip = tkfont.Font(family=family, size=11)
    self.f_link = tkfont.Font(family=family, size=10)
    self.f_result = tkfont.Font(family=family, size=34)
    self.ui_family = family

    root.title(self.ui["title"])
    root.configure(bg=BG)
    scale = root.winfo_fpixels("1i") / 96
    root.minsize(int(600 * scale), int(400 * scale))

    tk.Label(root, text=self.ui["title"].upper(), font=self.f_kicker, bg=BG, fg=MUTED
             ).pack(anchor="w", padx=32, pady=(22, 10))

    self.card = tk.Frame(root, bg=CARD, highlightthickness=1, highlightbackground=BORDER)
    self.card.pack(fill="both", expand=True, padx=28)
    self.body = tk.Frame(self.card, bg=CARD)
    self.body.pack(fill="both", expand=True, padx=36, pady=32)

    footer = tk.Frame(root, bg=BG)
    footer.pack(fill="x", padx=32, pady=(12, 20))
    tk.Label(footer, text=" ", font=self.f_link, bg=BG).pack(side="left")  # stała wysokość stopki
    self.back_link = self._link(footer, "← " + self.ui["back"], self.back)
    self.back_link.pack(side="left")
    self.restart_link = self._link(footer, self.ui["start-over"], self.restart)

    root.bind("<Key>", self._on_key)
    root.bind("<Escape>", lambda _: self.back())
    root.bind("<BackSpace>", lambda _: self.back())
    self.restart()

  # ---------- sterowanie ----------

  def restart(self) -> None:
    self.history.clear()
    self._replay()

  def back(self) -> None:
    if self.history:
      self.history.pop()
      self._replay()

  def choose(self, qid: str, values: list[str]) -> None:
    if not values:
      return
    self.history.append((qid, values))
    for v in values:
      self.engine.answer(qid, v)
    self._render()

  def _replay(self) -> None:
    """Cofanie = nowe środowisko CLIPS i ponowne podanie dotychczasowych odpowiedzi."""
    self.engine = Engine()
    for qid, values in self.history:
      self.engine.next_question()
      for v in values:
        self.engine.answer(qid, v)
    self._render()

  # ---------- widoki ----------

  def _render(self) -> None:
    for w in self.body.winfo_children():
      w.destroy()
    self.body.unbind("<Configure>")
    self.key_actions = []
    if self.history:
      self.back_link.pack(side="left")
    else:
      self.back_link.pack_forget()
    q = self.engine.next_question()
    # "Zacznij od nowa" w stopce tylko w trakcie dialogu; na ekranie wyniku jest duży przycisk
    if self.history and q is not None:
      self.restart_link.pack(side="right")
    else:
      self.restart_link.pack_forget()
    if q is None:
      self._show_result(self.engine.fonts())
    else:
      self._show_question(*q)

  def _show_question(self, qid: str, qtype: str, options: list[str]) -> None:
    meta = self.questions.get(qid, {})
    labels = meta.get("options", {})
    text = tk.Label(self.body, text=meta.get("text", qid), font=self.f_question, bg=CARD,
                    fg=INK, justify="left", anchor="w")
    text.pack(fill="x", anchor="w")
    self.body.bind("<Configure>", lambda e: text.configure(wraplength=e.width))

    options_box = tk.Frame(self.body, bg=CARD)
    options_box.pack(anchor="w", pady=(28, 0))
    multi = qtype == "multiple"
    chips: dict[str, Chip] = {}

    def on_click(opt: str):
      if multi:
        chips[opt].set_selected(not chips[opt].selected)
      else:
        self.choose(qid, [opt])

    for i, opt in enumerate(options):
      if i % self.MAX_PER_ROW == 0:
        row = tk.Frame(options_box, bg=CARD)
        row.pack(anchor="w", pady=(0, 10))
      chip = Chip(row, labels.get(opt, opt), lambda o=opt: on_click(o), self.f_chip)
      chip.pack(side="left", padx=(0, 10))
      chips[opt] = chip
      self.key_actions.append(lambda o=opt: on_click(o))

    if multi:
      confirm = lambda: self.choose(qid, [o for o in options if chips[o].selected])
      Chip(self.body, self.ui["next"], confirm, self.f_chip, primary=True).pack(anchor="w", pady=(8, 0))
      self.root.bind("<Return>", lambda _: confirm())
    else:
      self.root.unbind("<Return>")

  def _show_result(self, fonts: list[str]) -> None:
    self.root.unbind("<Return>")
    if not fonts:
      tk.Label(self.body, text=self.ui["no-result"], font=self.f_question, bg=CARD, fg=INK,
               anchor="w").pack(fill="x")
    else:
      tk.Label(self.body, text=self.ui["result"].upper(), font=self.f_kicker, bg=CARD, fg=MUTED,
               anchor="w").pack(fill="x")
      for font_id in fonts:
        name = self.font_names.get(font_id, font_id)
        family = self._installed_family(name)
        face = tkfont.Font(family=family or self.ui_family, size=self.f_result.cget("size"))
        tk.Label(self.body, text=name, font=face, bg=CARD, fg=INK, anchor="w").pack(fill="x", pady=(6, 0))
        if family:  # krój jest w systemie: pokaż próbkę tekstu w tym kroju
          tk.Label(self.body, text=self.ui["sample"], font=(family, 14), bg=CARD, fg=MUTED,
                   anchor="w").pack(fill="x")
    Chip(self.body, self.ui["start-over"], self.restart, self.f_chip, primary=True
         ).pack(anchor="w", pady=(28, 0))
    self.key_actions = [self.restart]

  # ---------- pomocnicze ----------

  def _installed_family(self, name: str) -> str | None:
    """Nazwa rodziny zainstalowanej w systemie, np. 'Comic Sans' -> 'Comic Sans MS'."""
    key = name.lower()
    if key in self.installed:
      return self.installed[key]
    return next((f for low, f in sorted(self.installed.items()) if low.startswith(key + " ")), None)

  def _link(self, master, text, command) -> tk.Label:
    link = tk.Label(master, text=text, font=self.f_link, bg=BG, fg=MUTED, cursor="hand2")
    link.bind("<Enter>", lambda _: link.configure(fg=INK))
    link.bind("<Leave>", lambda _: link.configure(fg=MUTED))
    link.bind("<Button-1>", lambda _: command())
    return link

  def _on_key(self, event) -> None:
    """Klawisze 1-9 wybierają odpowiedź."""
    if event.char.isdigit() and 1 <= int(event.char) <= len(self.key_actions):
      self.key_actions[int(event.char) - 1]()


def main() -> None:
  try:  # ostre czcionki na ekranach z skalowaniem (Windows)
    import ctypes
    ctypes.windll.shcore.SetProcessDpiAwareness(1) # type: ignore
  except (AttributeError, OSError):
    pass
  root = tk.Tk()
  App(root)
  root.mainloop()


if __name__ == "__main__":
  main()
