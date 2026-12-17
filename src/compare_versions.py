import json

a = json.load(open("results/ollama_3b_v1_t0_results.json"))
b = json.load(open("results/ollama_3b_v2_t0_results.json"))

for q in ["question03", "question05", "question13", "question18"]:
    print("=====", q, a[q]["question"])
    print("V1 (6 rules):")
    print(a[q]["sql"])
    print("V2 (10 rules):")
    print(b[q]["sql"])
    print()
