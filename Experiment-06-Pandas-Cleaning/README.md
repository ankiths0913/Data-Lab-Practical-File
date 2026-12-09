# Experiment 6: Data Cleaning and Transformation with Python and Pandas

## Aim

Load structured data, clean inconsistent values, handle duplicates and missing
values, convert types, and create derived columns using Python and Pandas.

## Files

- `raw_students.csv`: intentionally untidy source data
- `clean_data.py`: cleaning and transformation script
- `cleaned_students.csv`: generated cleaned output

## Setup

```bash
python3 -m venv .venv
.venv/bin/pip install pandas
```

## Run

```bash
.venv/bin/python clean_data.py
```

## Transformations

- Trims whitespace in text fields
- Removes duplicate rows
- Converts numeric columns
- Fills missing ages and fees with median values
- Converts age to integer
- Adds an annualized `fees_per_year` column
- Sorts records by student ID

## Result

The raw student dataset is normalized into `cleaned_students.csv` and duplicate
and missing-value issues are resolved reproducibly.
