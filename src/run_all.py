import glob
import json
import os
import sqlite3 

con = sqlite3.connect("data/mimic.db")
results = {}

for path in sorted(glob.glob("sql/question*.sql")):
    name = os.path.basename(path).replace(".sql", "")
    sql = open(path).read()
    question = sql.splitlines()[0].lstrip("- ").strip()
    rows = con.execute(sql).fetchall()
    results[name] = {"question": question, "rows": rows}
    print(name, rows[:3])

os.makedirs("results", exist_ok=True)
with open("results/expected_answers.json", "w") as f:
    json.dump(results, f, indent=2)

print(len(results), "questions saved")
con.close()
