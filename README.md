Luxury Housing Analysis — End-to-End Data Project

This project performs a complete data engineering + analytics + visualization pipeline for luxury housing projects in Bangalore.
It includes MySQL database creation, Python-based data cleaning, and Power BI dashboards to extract insights such as pricing trends, demand factors, and market hotspots.

📌 Project Overview

The goal of this project is to analyze luxury housing trends in Bangalore by:

Storing raw housing data inside a MySQL database

Cleaning & transforming the data using Python + Pandas

Building interactive dashboards using Power BI

Discovering patterns in price, unit size, buyer behavior, and locality quality

This is a complete real-world analytics workflow suitable for portfolios and interviews.

🗂️ Project Architecture
Data Source (CSV)
        ↓
MySQL Database (housing_db)
        ↓
Python + Pandas (Cleaning, Processing)
        ↓
Clean Table → luxury_housing_clean
        ↓
Power BI Dashboard (Interactive Visuals)

📁 Repository Structure
Luxury-Housing-Analysis/
│
├── data/
│   └── luxury_housing.csv             # Raw dataset
│
├── sql/
│   └── housing_db.sql                 # MySQL table creation script
│
├── notebooks/
│   └── Data_Cleaning.ipynb            # Python cleaning & EDA notebook
│
├── dashboard/
│   └── Luxury_Housing_Report.pbix     # Power BI dashboard
│
├── README.md                          # Project documentation
└── .gitignore

🛢️ MySQL Database Design

The main table used is:

luxury_housing

Property_ID

Micro_Market

Project_Name

Developer_Name

Unit_Size_Sqft

Configuration

Ticket_Price_Cr

Transaction_Type

Buyer_Type

Purchase_Quarter

Connectivity_Score

Amenity_Score

Possession_Status

Sales_Channel

NRI_Buyer

Locality_Infra_Score

Avg_Traffic_Time_Min

Buyer_Comments

Price_per_Sqft (derived feature)

🧹 Data Cleaning & Feature Engineering (Python)

Performed using Pandas, SQLAlchemy, and PyMySQL.

Key steps:

✔ Handled missing values
✔ Converted Unit_Size_Sqft and Ticket_Price_Cr to numeric
✔ Created new metric:

Price_per_Sqft = (Ticket_Price_Cr * 10000000) / Unit_Size_Sqft


✔ Removed duplicates
✔ Exported cleaned data back to MySQL

📊 Power BI Dashboards

The following dashboards were created:

1️⃣ Price Analysis Dashboard

Avg price per sqft by locality

Highest-priced micro-markets

Developer-wise pricing trends

2️⃣ Demand & Buyer Insights

Buyer type distribution

Booking trend by quarter

NRI vs Domestic buyer comparison

3️⃣ Geographical Insights (Map)

Where luxury projects are concentrated

Locality infrastructure score mapped on regions

4️⃣ Unit Size vs Price Scatter Plot

Correlation between unit size and price.

🔍 Key Insights

📌 Most luxury projects are concentrated in:

Whitefield

Koramangala

Indiranagar

Sarjapur Road

📌 Locality infrastructure score strongly affects price
📌 Unit size has a positive correlation with ticket price
📌 NRI buyers prefer high-scoring micro-markets
📌 Top developers consistently show premium pricing

🚀 How to Run This Project
1. Clone the repository
git clone https://github.com/Kani170207/Luxury-Housing-Analysis.git

2. Import MySQL schema

Run:

SOURCE sql/housing_db.sql;

3. Run the Jupyter notebook
   
jupyter notebook

5. Open Power BI file

Open Luxury_Housing_Report.pbix in Power BI Desktop.

🔧 Tools & Technologies

Python (Pandas, SQLAlchemy, PyMySQL)

MySQL Workbench + Server

Power BI

Jupyter Notebook

Git & GitHub

📈 Future Enhancements

Predict housing prices using Machine Learning

Add geospatial boundary polygons for accurate mapping

Automate ETL using Airflow

Deploy dashboard online using Power BI Service

🤝 Contributing

Pull requests are welcome!
If you want to add features or improve analysis, feel free to contribute.

📬 Contact

Author: Kanish
GitHub: https://github.com/Kani170207

Feel free to reach out for collaboration or suggestions!
