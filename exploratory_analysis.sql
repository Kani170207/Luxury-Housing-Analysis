-- ============================================================
-- LUXURY HOUSING SALES ANALYSIS
-- EXPLORATORY SQL
-- Database: housing_db
-- Table  : luxury_housing
-- ============================================================

USE housing_db;

-- 1. Total properties and booked properties
SELECT
    COUNT(*) AS total_properties,
    SUM(Booking_Flag) AS booked_properties,
    ROUND(100 * SUM(Booking_Flag) / COUNT(*), 2) AS booking_rate_pct
FROM luxury_housing;

-- 2. Average ticket price and average price per sqft
SELECT
    ROUND(AVG(Ticket_Price_Cr), 2) AS avg_ticket_price_cr,
    ROUND(MIN(Ticket_Price_Cr), 2) AS min_ticket_price_cr,
    ROUND(MAX(Ticket_Price_Cr), 2) AS max_ticket_price_cr,
    ROUND(AVG(Price_per_Sqft), 2) AS avg_price_per_sqft
FROM luxury_housing;

-- 3. Top micro-markets by number of properties
SELECT
    Micro_Market,
    COUNT(*) AS property_count
FROM luxury_housing
GROUP BY Micro_Market
ORDER BY property_count DESC;

-- 4. Micro-market performance
SELECT
    Micro_Market,
    COUNT(*) AS properties,
    SUM(Booking_Flag) AS bookings,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct,
    ROUND(AVG(Ticket_Price_Cr), 2) AS avg_ticket_price_cr,
    ROUND(AVG(Price_per_Sqft), 2) AS avg_price_per_sqft
FROM luxury_housing
GROUP BY Micro_Market
ORDER BY booking_rate_pct DESC;

-- 5. Top developers by project/property count
SELECT
    Developer_Name,
    COUNT(*) AS property_count,
    SUM(Booking_Flag) AS bookings
FROM luxury_housing
GROUP BY Developer_Name
ORDER BY property_count DESC;

-- 6. Developer performance
SELECT
    Developer_Name,
    COUNT(*) AS total_units,
    SUM(Booking_Flag) AS bookings,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct,
    ROUND(AVG(Ticket_Price_Cr), 2) AS avg_ticket_price_cr
FROM luxury_housing
GROUP BY Developer_Name
ORDER BY booking_rate_pct DESC;

-- 7. Buyer type analysis
SELECT
    Buyer_Type,
    COUNT(*) AS properties,
    SUM(Booking_Flag) AS bookings,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct
FROM luxury_housing
GROUP BY Buyer_Type
ORDER BY bookings DESC;

-- 8. NRI vs non-NRI buyers
SELECT
    CASE WHEN NRI_Buyer = 1 THEN 'NRI' ELSE 'Non-NRI' END AS buyer_category,
    COUNT(*) AS properties,
    SUM(Booking_Flag) AS bookings,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct
FROM luxury_housing
GROUP BY NRI_Buyer;

-- 9. Quarterly sales trend
SELECT
    Purchase_Quarter,
    Quarter_Number,
    COUNT(*) AS total_properties,
    SUM(Booking_Flag) AS bookings,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct,
    ROUND(AVG(Ticket_Price_Cr), 2) AS avg_ticket_price_cr
FROM luxury_housing
GROUP BY Purchase_Quarter, Quarter_Number
ORDER BY Quarter_Number;

-- 10. Configuration demand
SELECT
    Configuration,
    COUNT(*) AS properties,
    SUM(Booking_Flag) AS bookings,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct,
    ROUND(AVG(Ticket_Price_Cr), 2) AS avg_ticket_price_cr
FROM luxury_housing
GROUP BY Configuration
ORDER BY bookings DESC;

-- 11. Sales channel efficiency
SELECT
    Sales_Channel,
    COUNT(*) AS properties,
    SUM(Booking_Flag) AS bookings,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct
FROM luxury_housing
GROUP BY Sales_Channel
ORDER BY booking_rate_pct DESC;

-- 12. Possession status and booking
SELECT
    Possession_Status,
    COUNT(*) AS properties,
    SUM(Booking_Flag) AS bookings,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct
FROM luxury_housing
GROUP BY Possession_Status
ORDER BY booking_rate_pct DESC;

-- 13. Price band analysis
SELECT
    CASE
        WHEN Ticket_Price_Cr < 2 THEN 'Below 2 Cr'
        WHEN Ticket_Price_Cr < 5 THEN '2-5 Cr'
        WHEN Ticket_Price_Cr < 10 THEN '5-10 Cr'
        WHEN Ticket_Price_Cr < 20 THEN '10-20 Cr'
        ELSE '20+ Cr'
    END AS price_band,
    COUNT(*) AS properties,
    SUM(Booking_Flag) AS bookings,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct
FROM luxury_housing
GROUP BY price_band
ORDER BY MIN(Ticket_Price_Cr);

-- 14. Unit size vs ticket price
SELECT
    CASE
        WHEN Unit_Size_Sqft < 1500 THEN 'Below 1500 sqft'
        WHEN Unit_Size_Sqft < 2500 THEN '1500-2499 sqft'
        WHEN Unit_Size_Sqft < 4000 THEN '2500-3999 sqft'
        ELSE '4000+ sqft'
    END AS size_band,
    COUNT(*) AS properties,
    ROUND(AVG(Ticket_Price_Cr), 2) AS avg_ticket_price_cr,
    ROUND(AVG(Price_per_Sqft), 2) AS avg_price_per_sqft,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct
FROM luxury_housing
GROUP BY size_band
ORDER BY MIN(Unit_Size_Sqft);

-- 15. Connectivity and amenity scores
SELECT
    ROUND(AVG(Connectivity_Score), 2) AS avg_connectivity,
    ROUND(AVG(Amenity_Score), 2) AS avg_amenity,
    ROUND(AVG(Locality_Infra_Score), 2) AS avg_infrastructure,
    ROUND(AVG(Ticket_Price_Cr), 2) AS avg_price
FROM luxury_housing;

-- 16. Properties with high connectivity and amenities
SELECT
    Property_ID,
    Project_Name,
    Micro_Market,
    Ticket_Price_Cr,
    Connectivity_Score,
    Amenity_Score,
    Booking_Flag
FROM luxury_housing
WHERE Connectivity_Score >= 8
  AND Amenity_Score >= 8
ORDER BY Ticket_Price_Cr DESC;
