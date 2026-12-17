import json
import sqlite3

con = sqlite3.connect("data/mimic.db")
expected = json.load(open("results/expected_answers.json"))
results = json.load(open("results/ollama_3b_results.json"))

for name, item in results.items():
    if item["ok"]:
        continue
    print("=====", name)
    print("Question:", item["question"])
    print("Model SQL:", item["sql"])
    try:
        rows = con.execute(item["sql"]).fetchall()
        print("Model rows:", rows[:3])
    except Exception as e:
        print("ERROR:", e)
    print("Gold rows: ", expected[name]["rows"][:3])
    print()
