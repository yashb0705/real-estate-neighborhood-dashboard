# Real Estate and Neighborhood Data Analytics Dashboard

An interactive analytics dashboard built in Tableau, powered by a custom-designed MySQL database, that explores how property characteristics, neighborhood crime rates, and school quality relate to home prices across 300 properties and zip codes.

---

Live Dashboard

View the interactive dashboard on Tableau Public
https://public.tableau.com/app/profile/yash.bhagat2638/viz/HousingAnalytics/Dashboard1


Preview

![Dashboard Screenshot](screenshots/dashboard-overview.png)

---

## Project Overview

Homebuyers and real estate analysts often need to weigh property characteristics against neighborhood-level factors — like safety and school quality — when evaluating home value. Doing this by manually cross-referencing spreadsheets across multiple data sources is slow and error-prone.

This project builds a single relational dataset combining property listing data with neighborhood crime and school-quality metrics, then layers an interactive Tableau dashboard on top so users can filter, search, and visually compare home values across zip codes without touching raw data.

The workflow follows:

**CSV Data → MySQL (schema design, import, cleaning) → SQL Querying → Tableau (visualization & dashboard design) → Tableau Public (hosting)**

---

## Business Questions

The dashboard is designed to help answer:

1. How does home price vary across zip codes?
2. Is there a relationship between neighborhood crime rate and home price?
3. Is there a relationship between school rating and home price?
4. How do property age and square footage relate to price?
5. Which properties represent the best value relative to their neighborhood metrics?
6. Can users quickly filter and search properties by price, size, and neighborhood quality?

---

## Dataset

Source: [USA Housing Dataset](https://www.kaggle.com/datasets/arnavgupta1205/usa-housing-dataset) (Kaggle) — a synthetic dataset created for practicing housing market analysis, price prediction, and data visualization workflows.

The dataset (`housing_data`) contains **300 properties**, each with the following attributes:

| Field | Description |
|---|---|
| `property_id` | Unique property identifier |
| `price` | Listing price (USD) |
| `bedrooms` / `bathrooms` | Room counts |
| `square_feet` | Property size |
| `year_built` | Construction year |
| `garage_spaces` | Garage capacity |
| `lot_size` | Lot size (acres) |
| `zipcode` | Property zip code |
| `crime_rate` | Neighborhood crime rate index |
| `school_rating` | Local school district rating (1–9) |

**Summary statistics:**

| Metric | Value |
|---|---|
| Total properties | 300 |
| Average price | $522,762 |
| Price range | $112,666 – $999,684 |
| Average crime rate index | 49.3 |
| Average school rating | 5.1 / 9 |
| Average price per sq. ft. | $210.42 |
| Year built range | 1902 – 2022 |

---

## Data Preparation

The raw property data was imported into **MySQL Workbench** and structured into a single relational table. Data preparation included:

- Defining appropriate data types for each field (e.g. `decimal` for crime rate and lot size, `int` for counts and prices)
- Validating that all 300 rows imported without missing or null values
- Setting `property_id` as an auto-incrementing primary key
- Verifying zip code formatting consistency across all records

The cleaned table was then connected to Tableau for visualization.

---

## Analytical Approach

### 1. MySQL — Schema Design & Querying
MySQL was used as the database layer to structure and store the property dataset. SQL queries were written to validate data integrity and to support filtering and aggregation logic surfaced in the dashboard (e.g. average price by zip code, price by school rating tier).

### 2. Tableau — Dashboard Design & Visualization
Tableau connected directly to the MySQL database to build the interactive dashboard, including:

- **Dynamic KPI summary cards** — average price, average crime rate, and average school rating, updating live based on filter selections
- **Custom search and filter controls** — allowing users to narrow properties by zip code, price range, and other attributes
- **Continuous color-gradient bar charts** — visualizing price relative to property age and square footage

---

## Key Findings

### 1. Price varies widely by zip code, with no single dominant driver

Average price ranged from roughly **$113K to $1M** depending on zip code, but no single neighborhood attribute in this dataset explains that spread on its own.

### 2. Crime rate shows almost no linear relationship with price in this dataset

| Crime Rate Range | Avg. Price |
|---|---|
| 0–20 (low) | $501,603 |
| 20–40 | $547,183 |
| 40–60 | $531,657 |
| 60–80 | $535,889 |
| 80–100 (high) | $495,225 |

Correlation coefficient: **0.01** — essentially no linear relationship between crime rate and price in this dataset.

### 3. School rating also shows a weak relationship with price

| School Rating | Avg. Price |
|---|---|
| 1 | $517,211 |
| 3 | $575,489 |
| 5 | $476,084 |
| 8 | $607,485 |
| 9 | $500,749 |

Correlation coefficient: **0.03** — prices do not consistently increase with school rating in this dataset.

### 4. Square footage and property age are similarly weak predictors of price

Correlation with price was **0.04** for square footage and **-0.01** for property age, suggesting price in this dataset is not strongly driven by size or age alone.

> **Note:** This dataset is explicitly synthetic (per its Kaggle source), so variable relationships don't reflect real housing-market dynamics, where factors like school rating and crime rate typically show much stronger correlation with price. The value of this project lies in the database design, SQL querying, and Tableau dashboard-building workflow — the same approach applied to real-world listing data would be expected to surface much stronger, more actionable relationships.

---

## Dashboard Features

**KPI Summary Cards** — Live-updating average price, crime rate, and school rating based on active filters.

**Search & Filter Panel** — Users can narrow the property list by zip code, price range, and other attributes.

**Price vs. Age/Size Visualization** — Continuous color-gradient bar charts comparing home values against property age and square footage.

---

## Project Structure

```
real-estate-dashboard/
│
├── sql/
│   └── create_tables.sql        # Recreates database schema and imports the data
│
├── screenshots/
│   └── dashboard-overview.png   # Dashboard preview image(s)
│
└── README.md
```

---

## Tools & Technologies

### Database
- MySQL
- MySQL Workbench

### Visualization
- Tableau Desktop
- Tableau Public

### Version Control
- Git
- GitHub

---

## Limitations

- The dataset is synthetic by design (per its Kaggle source), so relationships between variables (crime rate, school rating, price, etc.) are weak and should not be interpreted as reflective of real housing markets.
- Crime rate and school rating are represented as single index values without indicating their original source or methodology.
- The dashboard reflects a snapshot of 300 properties at a single point in time. The "Property Age vs. Average Cost per Square Foot" chart compares properties by the year they were *built*, but this is a cross-sectional comparison, not a time series — the dataset does not track how any individual property's value has changed over time.

---

## Project Outcome

This project demonstrates an end-to-end analytics workflow from raw data to an interactive, shareable dashboard:

**Data Import → MySQL Schema Design → SQL Validation → Tableau Visualization → Tableau Public Hosting**

It showcases relational database design, SQL querying, and dashboard/UX design for data storytelling — skills directly transferable to real-world property, financial, or operational datasets.