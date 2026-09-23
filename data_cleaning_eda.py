"""
LUXURY HOUSING SALES ANALYSIS
Step 1: Data Cleaning & Feature Engineering

Input : data/raw_luxury_housing.csv
Output: data/clean_luxury_housing.csv
"""

import pandas as pd
import numpy as np
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parents[1]
RAW_FILE = BASE_DIR / "data" / "raw_luxury_housing.csv"
CLEAN_FILE = BASE_DIR / "data" / "clean_luxury_housing.csv"

# 1. Load raw data
df = pd.read_csv(RAW_FILE)

print("Shape before cleaning:", df.shape)
print("\nColumns:")
print(df.columns.tolist())
print("\nMissing values before cleaning:")
print(df.isnull().sum())

# 2. Standardize column names
df.columns = (
    df.columns
      .str.strip()
      .str.replace(" ", "_", regex=False)
      .str.replace("/", "_", regex=False)
)

# 3. Clean text columns
text_cols = df.select_dtypes(include=["object"]).columns
for col in text_cols:
    df[col] = df[col].astype(str).str.strip()
    df[col] = df[col].replace({"nan": np.nan, "None": np.nan, "": np.nan})

# 4. Convert numeric columns
numeric_cols = [
    "Unit_Size_Sqft",
    "Ticket_Price_Cr",
    "Connectivity_Score",
    "Amenity_Score",
    "Locality_Infra_Score",
    "Avg_Traffic_Time_Min",
    "Quarter_Number",
]

for col in numeric_cols:
    if col in df.columns:
        df[col] = pd.to_numeric(
            df[col].astype(str).str.replace(",", "", regex=False),
            errors="coerce"
        )

# 5. Clean NRI_Buyer and Booking_Flag
if "NRI_Buyer" in df.columns:
    df["NRI_Buyer"] = (
        df["NRI_Buyer"].astype(str).str.strip().str.lower()
        .map({
            "yes": 1, "y": 1, "true": 1, "1": 1,
            "no": 0, "n": 0, "false": 0, "0": 0
        })
    )

if "Booking_Flag" in df.columns:
    df["Booking_Flag"] = (
        df["Booking_Flag"].astype(str).str.strip().str.lower()
        .map({
            "yes": 1, "y": 1, "true": 1, "1": 1,
            "no": 0, "n": 0, "false": 0, "0": 0
        })
    )

# 6. Clean Purchase_Quarter
if "Purchase_Quarter" in df.columns:
    df["Purchase_Quarter"] = (
        df["Purchase_Quarter"]
        .astype(str)
        .str.upper()
        .str.replace(" ", "", regex=False)
    )

    # Extract quarter number if it is not already available
    if "Quarter_Number" not in df.columns:
        df["Quarter_Number"] = pd.to_numeric(
            df["Purchase_Quarter"].str.extract(r"Q([1-4])")[0],
            errors="coerce"
        )

# 7. Fill sensible missing numeric values with median
for col in numeric_cols:
    if col in df.columns:
        df[col] = df[col].fillna(df[col].median())

# 8. Fill missing categorical values
categorical_cols = df.select_dtypes(include=["object"]).columns
for col in categorical_cols:
    if df[col].isnull().any():
        mode = df[col].mode()
        df[col] = df[col].fillna(mode.iloc[0] if not mode.empty else "Unknown")

# 9. Remove duplicate Property_ID rows where available
if "Property_ID" in df.columns:
    df = df.drop_duplicates(subset=["Property_ID"], keep="first")
else:
    df = df.drop_duplicates()

# 10. Feature engineering: Price per Sqft
if {"Ticket_Price_Cr", "Unit_Size_Sqft"}.issubset(df.columns):
    # 1 Crore = 10,000,000 INR
    df["Price_per_Sqft"] = (
        df["Ticket_Price_Cr"] * 10_000_000 / df["Unit_Size_Sqft"]
    ).round(2)

# 11. Basic validation
if "Unit_Size_Sqft" in df.columns:
    df.loc[df["Unit_Size_Sqft"] <= 0, "Unit_Size_Sqft"] = np.nan

if "Ticket_Price_Cr" in df.columns:
    df.loc[df["Ticket_Price_Cr"] < 0, "Ticket_Price_Cr"] = np.nan

# Recalculate price/sqft after validation
if {"Ticket_Price_Cr", "Unit_Size_Sqft"}.issubset(df.columns):
    df["Price_per_Sqft"] = (
        df["Ticket_Price_Cr"] * 10_000_000 / df["Unit_Size_Sqft"]
    ).round(2)

# 12. Save cleaned dataset
df.to_csv(CLEAN_FILE, index=False)

print("\nShape after cleaning:", df.shape)
print("\nMissing values after cleaning:")
print(df.isnull().sum())
print("\nClean file saved to:", CLEAN_FILE)
print("\nPreview:")
print(df.head())
