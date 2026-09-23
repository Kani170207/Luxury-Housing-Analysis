-- ============================================================
-- LUXURY HOUSING SALES ANALYSIS
-- MySQL DATABASE SETUP
-- ============================================================

CREATE DATABASE IF NOT EXISTS housing_db;
USE housing_db;

DROP TABLE IF EXISTS luxury_housing;

CREATE TABLE luxury_housing (
    Property_ID VARCHAR(50) PRIMARY KEY,
    Micro_Market VARCHAR(100),
    Project_Name VARCHAR(150),
    Developer_Name VARCHAR(150),
    Unit_Size_Sqft DECIMAL(12,2),
    Configuration VARCHAR(50),
    Ticket_Price_Cr DECIMAL(12,3),
    Transaction_Type VARCHAR(50),
    Buyer_Type VARCHAR(50),
    Purchase_Quarter VARCHAR(20),
    Connectivity_Score DECIMAL(6,2),
    Amenity_Score DECIMAL(6,2),
    Possession_Status VARCHAR(50),
    Sales_Channel VARCHAR(50),
    NRI_Buyer TINYINT,
    Locality_Infra_Score DECIMAL(6,2),
    Avg_Traffic_Time_Min DECIMAL(8,2),
    Buyer_Comments TEXT,
    Quarter_Number INT,
    Booking_Flag TINYINT,
    Price_per_Sqft DECIMAL(14,2)
);

-- Recommended import:
-- 1. First create the table above.
-- 2. Clean the data using python/data_cleaning_eda.py.
-- 3. Import data/clean_luxury_housing.csv using MySQL Workbench
--    Table Data Import Wizard, or use the LOAD DATA statement below.

-- Example LOAD DATA command:
-- SET GLOBAL local_infile = 1;
--
-- LOAD DATA LOCAL INFILE 'C:/YOUR_PATH/clean_luxury_housing.csv'
-- INTO TABLE luxury_housing
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- Check the imported data
SELECT COUNT(*) AS total_properties
FROM luxury_housing;

SELECT *
FROM luxury_housing
LIMIT 10;
