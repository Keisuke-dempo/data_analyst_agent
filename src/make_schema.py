import sqlite3

con = sqlite3.connect("data/mimic.db")

tables = ["patients", "admissions", "diagnoses_icd", "d_icd_diagnoses"]
lines = []

for name in tables:
    rows = con.execute(f"PRAGMA table_info({name})").fetchall()
    columns = []
    for row in rows:
        columns.append(row[1])
    lines.append(f"Table {name}: " + ", ".join(columns))

notes = [
    "The database is SQLite.",
    "Use julianday(a) - julianday(b) for date differences in days.",
    "diagnoses_icd joins to d_icd_diagnoses on both icd_code and icd_version.",
    "admissions joins to diagnoses_icd on hadm_id.",
    "patients joins to admissions on subject_id.",
    "hospital_expire_flag is 1 if the patient died in hospital, 0 if they survived.",
    # v2 rules (turned off for the v1 run)
    # "When you JOIN tables, write every column with its table nickname, like p.subject_id.",
    # "To count patients, use COUNT(DISTINCT p.subject_id), because one patient can have many admissions.",
    # "If the question says rounded to N decimal places, wrap the final number in ROUND(value, N).",
    # "If the question asks for one number, return one row. Do not use GROUP BY unless the question asks for results per group.",
    "When asked to count admissions, use COUNT(DISTINCT hadm_id.)",
    "When asked to count patients, use COUNT(DISTINCT subject_id).",
    "Check whether the question asks about admissions or patients before writing the SQL",
]

text = "\n".join(lines) + "\n\nRules:\n" + "\n".join(notes)

with open("data/schema.txt", "w") as f:
    f.write(text)

print(text)
