import json
from tkinter import *
from tkinter.ttk import *
import clips

with open("text.json", encoding="utf-8") as f:
    dane = json.load(f)

questions = dane["questions"]

env = clips.Environment()
env.load("reguly.clp")
env.reset()

def znajdz_tekst_pytania(id_pytania):
    return questions.get(id_pytania, {}).get("text", "")

def znajdz_tekst_tranzycji(id_pytania, odpowiedz):
    klucz = "transition_yes" if odpowiedz == "yes" else "transition_no"
    return questions.get(id_pytania, {}).get(klucz, "")

def nazwa(x):
    return x.name if hasattr(x, "name") else str(x)

master = Tk()
master.geometry("350x300")

tekst_przejscia = StringVar()
tekst_pytania   = StringVar()

Label(master, textvariable=tekst_przejscia, wraplength=320,
      font=("Arial", 9, "italic"), foreground="gray").pack(pady=(10, 5))
Label(master, textvariable=tekst_pytania, wraplength=320,
      font=("Arial", 12, "bold")).pack(pady=5)

v = StringVar(master, "yes")
Radiobutton(master, text="Yes", variable=v, value="yes").pack(side=TOP, ipady=2)
Radiobutton(master, text="No",  variable=v, value="no").pack(side=TOP, ipady=2)

aktualne_pytanie = None
czekamy_na_odpowiedz = False

def odswiez_widok():
    global aktualne_pytanie, czekamy_na_odpowiedz

    id_pyt = None
    id_tranz = None
    odp_tranz = None
    id_rozw = None

    for fact in env.facts():
        if fact.template.name == "pytanie-aktywne":
            id_pyt = nazwa(fact["id"])
        if fact.template.name == "tranzycja-aktywna":
            id_tranz = nazwa(fact["pytanie"])
            odp_tranz = nazwa(fact["odpowiedz"])
        if fact.template.name == "rozwiazanie-aktywne":
            id_rozw = nazwa(fact["id"])

    if id_tranz is not None:
        tekst_przejscia.set(znajdz_tekst_tranzycji(id_tranz, odp_tranz))
    else:
        tekst_przejscia.set("")

    if id_rozw is not None:
        tekst_pytania.set(znajdz_tekst_pytania(id_rozw))
        czekamy_na_odpowiedz = False
    elif id_pyt is not None:
        tekst_pytania.set(znajdz_tekst_pytania(id_pyt))
        aktualne_pytanie = id_pyt
        czekamy_na_odpowiedz = True

def zatwierdz():
    global aktualne_pytanie
    if not czekamy_na_odpowiedz or not aktualne_pytanie:
        return
    odp = v.get()

    env.assert_string(f"(odpowiedz (pytanie {aktualne_pytanie}) (wartosc {odp}))")
    env.run()
    print([(f.template.name, {s: str(f[s]) for s in f.template.slots}) for f in env.facts()])
    odswiez_widok()

Button(master, text="Zatwierdź", command=zatwierdz).pack(pady=10)

env.run()
odswiez_widok()

mainloop()