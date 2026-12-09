# Experiment 8: Data Validation and Quality Assessment

## Aim

Validate sensor readings, assess missing values and duplicates, identify
values outside defined ranges, and generate a basic quality report.

## Setup

```bash
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
```

## Run

```bash
.venv/bin/python quality_assessment.py
```

## Quality Rules

- Temperature must be between `-40` and `85` degrees Celsius
- Humidity must be between `0` and `100` percent
- Duplicate rows are counted
- Missing values are counted per column
- Completeness is the percentage of non-missing cells
- Invalid readings are excluded from `validated_readings.csv`

## Generated Outputs

- `quality_report.json`: machine-readable quality assessment
- `validated_readings.csv`: records that satisfy the range rules

## Result

The script reports data completeness, duplicate records, and invalid readings
so that analytical applications can handle data quality issues explicitly.
