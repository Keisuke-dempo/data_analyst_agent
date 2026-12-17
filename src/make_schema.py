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

with open("data/schema.txt", "w") as f:
    f.write("\n".join(lines))

print(open("data/schema.txt").read())

notes = [
    "The database is SQLite.",
    "Use julianday(a) - julianday(b) for date differences in days",
    "diagnoses_icd joins to d_icd_diagnoses on both icd_code and icd_version",
    "admissions joins to diagnoses_icd on hadm_id",
    "patients joins to admissions on subject_id",
    "hospital_expire_flag is 1 if the patient died in hospital, 0 if they survived."
]

text = "\n".join(lines) + "\n\nRules:\n" + "\n".join(notes)

with open("data/schema.txt", "w") as f:
    f.write(text)

print(text)
