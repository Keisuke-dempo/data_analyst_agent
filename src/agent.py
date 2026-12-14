def ask_model_bad(question, schema):
    # faek model that ignores the question and returns same 
    return "SELECT 2;"
print(ask_model_bad("How many patients are there?", "")) 

import sqlite3

con = sqlite3.connect("data/mimic.db")
sql = ask_model_bad("How many patients are there?", "")
rows = con.execute(sql).fetchall()
print(rows)

# lil function to make python recognize the two ans same
def same(a, b):
    clean_a = [list(row) for row in a]
    clean_b = [list(row) for row in b]
    return clean_a == clean_b
        
import json
import glob

def ask_model_perfect(question, scheman):
    for path in sorted(glob.glob("sql/question*.sql")):
        sql = open(path).read()
        first_line = sql.splitlines()[0].lstrip("- ").strip()
        if first_line == question:
            return sql


expected = json.load(open("results/expected_answers.json"))
score =0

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



