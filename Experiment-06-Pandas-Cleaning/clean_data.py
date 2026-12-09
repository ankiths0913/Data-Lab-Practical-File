from pathlib import Path

import pandas as pd


BASE_DIR = Path(__file__).resolve().parent
INPUT_PATH = BASE_DIR / "raw_students.csv"
OUTPUT_PATH = BASE_DIR / "cleaned_students.csv"

raw = pd.read_csv(INPUT_PATH)

cleaned = raw.copy()
cleaned["name"] = cleaned["name"].str.strip()
cleaned["department"] = cleaned["department"].str.strip()

# Remove exact duplicate rows.
cleaned = cleaned.drop_duplicates()

# Fill numeric missing values with column averages.
for column in ("age", "fees"):
    cleaned[column] = pd.to_numeric(cleaned[column], errors="coerce")
    cleaned[column] = cleaned[column].fillna(cleaned[column].median())

cleaned["age"] = cleaned["age"].astype(int)
cleaned["fees"] = cleaned["fees"].astype(float)

# Add a derived column for reporting.
cleaned["fees_per_year"] = (cleaned["fees"] / 4).round(2)
cleaned = cleaned.sort_values("student_id").reset_index(drop=True)

cleaned.to_csv(OUTPUT_PATH, index=False)

print(cleaned.to_string(index=False))
print(f"\nCleaned rows: {len(cleaned)}")
