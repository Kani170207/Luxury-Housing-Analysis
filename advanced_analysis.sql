-- ============================================================
-- LUXURY HOUSING SALES ANALYSIS
-- ADVANCED SQL / BUSINESS INSIGHTS
-- ============================================================

USE housing_db;

-- 1. Top projects by bookings
SELECT
    Project_Name,
    Developer_Name,
    Micro_Market,
    COUNT(*) AS total_units,
    SUM(Booking_Flag) AS bookings,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct,
    ROUND(AVG(Ticket_Price_Cr), 2) AS avg_ticket_price_cr
FROM luxury_housing
GROUP BY Project_Name, Developer_Name, Micro_Market
ORDER BY bookings DESC
LIMIT 10;

-- 2. Estimated booked sales value
SELECT
    Developer_Name,
    ROUND(SUM(CASE WHEN Booking_Flag = 1 THEN Ticket_Price_Cr ELSE 0 END), 2)
        AS booked_sales_value_cr
FROM luxury_housing
GROUP BY Developer_Name
ORDER BY booked_sales_value_cr DESC;

-- 3. Micro-market revenue / booked value
SELECT
    Micro_Market,
    ROUND(SUM(CASE WHEN Booking_Flag = 1 THEN Ticket_Price_Cr ELSE 0 END), 2)
        AS booked_value_cr,
    SUM(Booking_Flag) AS bookings
FROM luxury_housing
GROUP BY Micro_Market
ORDER BY booked_value_cr DESC;

-- 4. Rank developers by booking rate
SELECT
    Developer_Name,
    COUNT(*) AS total_units,
    SUM(Booking_Flag) AS bookings,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct,
    DENSE_RANK() OVER (
        ORDER BY AVG(Booking_Flag) DESC
    ) AS booking_rate_rank
FROM luxury_housing
GROUP BY Developer_Name
ORDER BY booking_rate_rank;

-- 5. Rank micro-markets by average price per sqft
SELECT
    Micro_Market,
    ROUND(AVG(Price_per_Sqft), 2) AS avg_price_per_sqft,
    DENSE_RANK() OVER (
        ORDER BY AVG(Price_per_Sqft) DESC
    ) AS price_rank
FROM luxury_housing
GROUP BY Micro_Market
ORDER BY price_rank;

-- 6. High-value booked properties
SELECT
    Property_ID,
    Project_Name,
    Developer_Name,
    Micro_Market,
    Ticket_Price_Cr,
    Price_per_Sqft
FROM luxury_housing
WHERE Booking_Flag = 1
ORDER BY Ticket_Price_Cr DESC
LIMIT 20;

-- 7. Sales channel + buyer type
SELECT
    Sales_Channel,
    Buyer_Type,
    COUNT(*) AS total_properties,
    SUM(Booking_Flag) AS bookings,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct
FROM luxury_housing
GROUP BY Sales_Channel, Buyer_Type
ORDER BY booking_rate_pct DESC;

-- 8. Amenity score bands and booking rate
SELECT
    CASE
        WHEN Amenity_Score < 5 THEN 'Low'
        WHEN Amenity_Score < 8 THEN 'Medium'
        ELSE 'High'
    END AS amenity_band,
    COUNT(*) AS properties,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct,
    ROUND(AVG(Ticket_Price_Cr), 2) AS avg_ticket_price_cr
FROM luxury_housing
GROUP BY amenity_band
ORDER BY MIN(Amenity_Score);

-- 9. Connectivity score bands and booking rate
SELECT
    CASE
        WHEN Connectivity_Score < 5 THEN 'Low'
        WHEN Connectivity_Score < 8 THEN 'Medium'
        ELSE 'High'
    END AS connectivity_band,
    COUNT(*) AS properties,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct,
    ROUND(AVG(Ticket_Price_Cr), 2) AS avg_ticket_price_cr
FROM luxury_housing
GROUP BY connectivity_band
ORDER BY MIN(Connectivity_Score);

-- 10. Locality infrastructure vs booking
SELECT
    CASE
        WHEN Locality_Infra_Score < 5 THEN 'Low Infrastructure'
        WHEN Locality_Infra_Score < 8 THEN 'Medium Infrastructure'
        ELSE 'High Infrastructure'
    END AS infrastructure_band,
    COUNT(*) AS properties,
    SUM(Booking_Flag) AS bookings,
    ROUND(100 * AVG(Booking_Flag), 2) AS booking_rate_pct
FROM luxury_housing
GROUP BY infrastructure_band
ORDER BY MIN(Locality_Infra_Score);

-- 11. Projects with above-average price AND above-average amenities
SELECT
    Project_Name,
    Developer_Name,
    ROUND(AVG(Ticket_Price_Cr), 2) AS avg_price_cr,
    ROUND(AVG(Amenity_Score), 2) AS avg_amenity_score
FROM luxury_housing
GROUP BY Project_Name, Developer_Name
HAVING AVG(Ticket_Price_Cr) > (SELECT AVG(Ticket_Price_Cr) FROM luxury_housing)
   AND AVG(Amenity_Score) > (SELECT AVG(Amenity_Score) FROM luxury_housing)
ORDER BY avg_price_cr DESC;

-- 12. Monthly/quarterly-style summary for Power BI export
SELECT
    Purchase_Quarter,
    COUNT(*) AS properties,
    SUM(Booking_Flag) AS bookings,
    ROUND(SUM(CASE WHEN Booking_Flag = 1 THEN Ticket_Price_Cr ELSE 0 END), 2)
        AS booked_value_cr,
    ROUND(AVG(Ticket_Price_Cr), 2) AS avg_ticket_price_cr,
    ROUND(AVG(Price_per_Sqft), 2) AS avg_price_per_sqft
FROM luxury_housing
GROUP BY Purchase_Quarter
ORDER BY MIN(Quarter_Number);
