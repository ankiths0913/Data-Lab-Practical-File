import json
from pathlib import Path

import pandas as pd


BASE_DIR = Path(__file__).resolve().parent
DATA_PATH = BASE_DIR / "sensor_readings.csv"
REPORT_PATH = BASE_DIR / "quality_report.json"

df = pd.read_csv(DATA_PATH)

missing = df.isna().sum()
duplicate_count = int(df.duplicated().sum())
invalid_temperature = df[
    df["temperature_c"].notna()
    & ~df["temperature_c"].between(-40, 85)
]
invalid_humidity = df[
    df["humidity_pct"].notna()
    & ~df["humidity_pct"].between(0, 100)
]

report = {
    "row_count": int(len(df)),
    "column_count": int(len(df.columns)),
    "missing_values": {column: int(count) for column, count in missing.items()},
    "duplicate_rows": duplicate_count,
    "invalid_temperature_count": int(len(invalid_temperature)),
    "invalid_humidity_count": int(len(invalid_humidity)),
    "completeness_percent": round(
        (1 - df.isna().sum().sum() / df.size) * 100, 2
    ),
    "invalid_reading_ids": {
        "temperature": invalid_temperature["reading_id"].tolist(),
        "humidity": invalid_humidity["reading_id"].tolist(),
    },
}

REPORT_PATH.write_text(json.dumps(report, indent=2), encoding="utf-8")

print(json.dumps(report, indent=2))

valid = df[
    df["temperature_c"].between(-40, 85, inclusive="both")
    & df["humidity_pct"].between(0, 100, inclusive="both")
].copy()
valid["status"] = valid["status"].str.lower()
valid.to_csv(BASE_DIR / "validated_readings.csv", index=False)
