# data_analyst_agent

This project tests SQL queries written by an AI model on hospital data. The data is the MIMIC-IV demo: 100 patients in a SQLite database. I wrote 30 questions with answers I checked myself, then compared the model's results with my answers. The goal was to find problems in three places: the model, my prompts, and my own test.

## Data and test

The data is the MIMIC-IV demo (https://physionet.org/content/mimic-iv-demo/), a SQLite database with four tables: `patients`, `admissions`, `diagnoses_icd` and `d_icd_diagnoses`. I wrote the SQL for all 30 questions myself (`sql/`). A script runs my SQL and saves the results as the correct answers (`results/expected_answers.json`).

The model only writes SQL. It sees table and column names, never patient rows. My test runs the SQL and compares the results with my answers.

## Results

| Version | What changed | Score (of 30) |
|---|---|---|
| v1 | 6 basic rules | 11 |
| v2 | v1 + 4 extra rules | 7 |
| v3 | v1 + a rule about counting admissions and patients (with a typo) | 11 |
| v3.1 | v3 with the typo fixed | 12 |

Model: qwen2.5-coder 3B, run locally with Ollama. Temperature 0. The prompt for each version is in `schemas/`.

Adding four rules lowered the score from 11/30 to 7/30. In the SQL I found that the counting rule was applied to every count, so questions about admissions (Q3, Q5, Q18) were answered by counting patients.

Fixing one misplaced period in a rule changed one question (Q22) and raised the score from 11/30 to 12/30. This shows that small models react to tiny wording changes, so I do not claim that v3.1 is a better prompt.

## What failed and why

| Cause | Whose fault | Example |
|---|---|---|
| Missing table prefix on a column | Model | Q2 |
| Misread the question | Model | Q3 (in v2) |
| Invented columns | Model | Q22 |
| Rounding expected but not asked | Test (fixed) | Q24 |
| Output layout not specified | Test (fixed) | Q9, Q14 |

After the first run, I clarified three questions (Q9, Q14, Q24). Q24 had not asked for rounding, and Q9 and Q14 had not fixed the layout of the answer. I changed only the wording about format, not the logic, and I reran all versions on the updated test. The scores above are from the updated test.

## Limits

- **Small test.** 30 questions on a 100-patient demo database. The results show a method, not a final ranking.
- **One model.** I tested only one small model (3B). Results may differ for other models.
- **Few repeats.** Temperature was 0, and v1, v2 and v3 gave the same results when repeated. v3.1 was run once.
- **Strict scorer.** It compares exact decimals and row order, so a correct answer with different rounding or order can be marked wrong.

## How to run

1. Download the MIMIC-IV demo from the PhysioNet link above and put the `hosp` folder in `data/hosp/`. The data is not in this repo.
2. Install the packages: `pip install pandas ollama`
3. Install Ollama (ollama.com) and download the model: `ollama pull qwen2.5-coder:3b`
4. Run the scripts in order:
   - `python src/load_data.py` (builds `data/mimic.db`)
   - `python src/run_all.py` (runs my SQL and saves the correct answers)
   - `python src/make_schema.py` (builds `data/schema.txt`)
   - `python src/agent.py` (scores the model)

To test a different prompt, copy a file from `schemas/` to `data/schema.txt`, and change the label on the last line of `src/agent.py`.
