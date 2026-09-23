# Luxury Housing Sales Analysis

## Project Overview
A data analytics project for analyzing luxury residential housing sales using:

- Python / Pandas for data cleaning and feature engineering
- MySQL for database storage and SQL analysis
- Power BI for dashboarding and business insights
- CSV for raw and cleaned data
- GitHub for project version control

## Workflow

Raw CSV
→ Python Cleaning & Feature Engineering
→ Clean CSV
→ MySQL Database
→ SQL Analysis
→ Power BI Dashboard
→ Business Insights

## Folder Structure

```text
Luxury_Housing_Analysis/
│
├── data/
│   ├── raw_luxury_housing.csv
│   └── clean_luxury_housing.csv
│
├── python/
│   └── data_cleaning_eda.py
│
├── sql/
│   ├── database_setup.sql
│   ├── exploratory_analysis.sql
│   └── advanced_analysis.sql
│
├── README.md
└── requirements.txt
```

## Database

Database: `housing_db`

Table: `luxury_housing`

The table contains 21 analytical fields:

1. Property_ID
2. Micro_Market
3. Project_Name
4. Developer_Name
5. Unit_Size_Sqft
6. Configuration
7. Ticket_Price_Cr
8. Transaction_Type
9. Buyer_Type
10. Purchase_Quarter
11. Connectivity_Score
12. Amenity_Score
13. Possession_Status
14. Sales_Channel
15. NRI_Buyer
16. Locality_Infra_Score
17. Avg_Traffic_Time_Min
18. Buyer_Comments
19. Quarter_Number
20. Booking_Flag
21. Price_per_Sqft

## Python Steps

The Python script:

- loads the raw CSV
- standardizes column names
- removes extra spaces
- converts numeric fields
- handles missing values
- converts NRI and booking indicators into 0/1
- removes duplicate properties
- calculates `Price_per_Sqft`
- exports `clean_luxury_housing.csv`

### Price per Sqft Formula

```text
Price_per_Sqft =
Ticket_Price_Cr × 10,000,000 / Unit_Size_Sqft
```

## MySQL Steps

1. Open MySQL Workbench.
2. Run `sql/database_setup.sql`.
3. Run the Python cleaning script.
4. Import `clean_luxury_housing.csv` into `housing_db.luxury_housing`.
5. Run `sql/exploratory_analysis.sql`.
6. Run `sql/advanced_analysis.sql`.
7. Connect MySQL to Power BI.

## Power BI Dashboard Ideas

### KPI Cards
- Total Properties
- Total Bookings
- Booking Rate
- Average Ticket Price
- Average Price per Sqft
- Booked Sales Value

### Visuals
- Bookings by Micro-Market
- Booking Rate by Developer
- Quarterly Booking Trend
- Buyer Type Distribution
- Price Band vs Booking Rate
- Sales Channel Performance
- Average Price per Sqft by Micro-Market
- Connectivity vs Booking Rate
- Amenity Score vs Booking Rate

## Main Business Questions

- Which micro-markets have the highest booking activity?
- Which developers have the highest booking volume?
- How does ticket price vary across micro-markets?
- Which buyer types contribute most to bookings?
- How does price per sqft differ across locations?
- Does higher connectivity correspond with higher booking rates?
- Does amenity score relate to booking performance?
- Which sales channels have stronger booking rates?
- Which configuration types have higher demand?
- What is the quarterly trend in bookings and booked value?
