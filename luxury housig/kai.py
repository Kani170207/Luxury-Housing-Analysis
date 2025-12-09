# --------------------------------------
# LUXURY HOUSING SALES ANALYSIS - PYTHON
# STEP 1: DATA CLEANING & FEATURE ENGINEERING
# --------------------------------------
# Install required packages from your shell/terminal, for example:
#   python -m pip install --upgrade pip
#   pip install pandas numpy
import pandas as pd
import numpy as np
# ---------------------------
# 1. LOAD RAW DATA
# ---------------------------

file_path = "Luxury_Housing_Data.csv"   # change if needed
df = pd.read_csv(file_path)

print("Shape before cleaning:", df.shape)
df.head()
