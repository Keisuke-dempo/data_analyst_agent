import glob
import json
import sqlite3
import ollama

con = sqlite3.connect("data/mimic.db")

def ask_model_bad(question, schema):
    # Fake model: ignores the question and always returns the same SQL
    return "SELECT 2;"


def ask_model_perfect(question, schema):
    # Fake model: finds my own SQL file by matching the question text
    for path in sorted(glob.glob("sql/question*.sql")):
        sql = open(path).read()
        first_line = sql.splitlines()[0].lstrip("- ").strip()
        if first_line == question:
            return sql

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

expected = json.load(open("results/expected_answers.json"))
score = 0

for name, item in expected.items():
    question = item["question"]
    gold_rows = item["rows"]
    sql = ask_model_perfect(question, "")
    try:
        rows = con.execute(sql).fetchall()
    except Exception:
        rows = None
    if rows is not None and same(rows, gold_rows):
        score = score + 1

print(score, "out of", len(expected))

sample = "Here it is:\n```sql\nSELECT COUNT(*) FROM patients;\n```\nDone."
print(clean_sql(sample))

def ask_model_ollama(question, schema):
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
    )
    return clean_sql(response["message"]["content"])


schema = open("data/schema.txt").read()
print(ask_model_ollama("How many patients are there?", schema))
