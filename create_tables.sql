-- Real Estate and Neighborhood Data Analytics
-- File: 01_create_tables.sql
-- Purpose: Create MySQL table for the real estate analysis

-- 1. Housing Data Table

CREATE TABLE housing_data (
    property_id INTEGER PRIMARY KEY AUTO_INCREMENT,
    price INTEGER NOT NULL,
    bedrooms INTEGER NOT NULL,
    bathrooms DECIMAL(3, 1) NOT NULL,
    square_feet INTEGER NOT NULL,
    year_built INTEGER NOT NULL,
    garage_spaces INTEGER NOT NULL,
    lot_size DECIMAL(4, 2) NOT NULL,
    zipcode VARCHAR(10) NOT NULL,
    crime_rate DECIMAL(5, 2) NOT NULL,
    school_rating INTEGER NOT NULL
);
