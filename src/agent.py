import glob
import json
import os
import sqlite3
import ollama

con = sqlite3.connect("data/mimic.db")

def clean_sql(text):
    # Keep only the SQL if the model wrapped it in a code block
    if "```" in text:
        text = text.split("```")[1]
        if text.startswith("sql"):
            text = text[3:]
    return text.strip()


def same(a, b):
    # True if two results match (tuples and lists count as equal)
    clean_a = [list(row) for row in a]
    clean_b = [list(row) for row in b]
    return clean_a == clean_b

def ask_model_bad(question,schema):
    # Fake model: always returns the same SQL
    return "SELECT 2;"


def ask_model_perfect(question, schema):
    # Fake model: finds my own SQL file by matching the question text
    for path in sorted(glob.glob("sql/question*.sql")):
        sql = open(path).read()
        first_line = sql.splitlines()[0].lstrip("- ").strip()
        if first_line == question:
            return sql


def ask_model_ollama(question, schema):
    # Real model running on my laptop
    prompt = (
        "You write SQLite queries.\n\n"
        + schema
        + "\n\nQuestion: "
        + question
        + "\nReturn only the SQL query. No explanation."
    )
    response = ollama.chat(
        model="qwen2.5-coder:3b",
        messages=[{"role": "user", "content": prompt}],
        options= {"temperature": 0},
    )
    return clean_sql(response["message"]["content"])


expected = json.load(open("results/expected_answers.json"))
schema = open("data/schema.txt").read()


def run_test(ask_model, label):
    score = 0
    details = {}
    for name, item in expected.items():
        question = item["question"]
        gold_rows = item["rows"]
        sql = ask_model(question, schema)
        try:
            rows = con.execute(sql).fetchall()
        except Exception:
            rows = None
        ok = rows is not None and same(rows, gold_rows)
        if ok:
            score = score + 1
        print(name, "right" if ok else "WRONG")
        details[name] = {"question": question, "sql": sql, "ok": ok}
    print(label, score, "out of", len(expected))
    os.makedirs("results", exist_ok=True)
    with open(f"results/{label}_results.json", "w") as f:
        json.dump(details, f, indent=2)


run_test(ask_model_ollama, "ollama_3b_v3_1_t0_b")
