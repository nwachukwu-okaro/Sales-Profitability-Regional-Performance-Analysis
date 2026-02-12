# Sales-Profitability-Regional-Performance-Analysis

# Project Overview

This project analyzes a multi-year sales dataset (2011–2016) to evaluate profitability trends across time and geography.

Using SQL-based financial modeling, the analysis transforms raw sales records into structured business intelligence that answers:

How profit evolved quarterly and annually

Which quarters generated the highest returns

Which regions (countries) drove the most and least profitability

Where performance optimization opportunities exist

The objective was to convert transactional revenue-cost data into executive-level profitability insights that support strategic growth and expansion planning.

# Tech Stack & SQL Techniques

SQL (PostgreSQL-style syntax)

Common Table Expressions (CTEs)

Date Type Conversion (ALTER COLUMN, TO_DATE)

Time-Series Analysis (EXTRACT, Quarter Mapping)

Aggregations (SUM, MAX, MIN)

Subqueries

Conditional Logic (CASE statements)

GROUP BY / HAVING filtering

Profit Modeling (SUM(revenue) - SUM(cost))

# Business Questions Solved
Time-Based Profit Analysis

What was total profit across all quarters (Q1–Q4) from 2011–2016?

What profit was generated specifically in Q2 each year?

What was the annual profit trend over six years?

Regional Profit Analysis

Which countries generated the highest profit of all time?

Which countries generated the lowest profit?

Where should expansion or performance optimization efforts focus?

# Technical Approach
**1. Data Preparation**

Converted sales_date from VARCHAR to DATE format using:

ALTER TABLE sales_data 
ALTER COLUMN sales_date TYPE DATE 
USING to_date(sales_date, 'MM-DD-YYYY');


Ensured accurate time-based calculations and extraction.

**2️.Time-Series Profit Modeling**

Quarter Classification

Extracted month values using:

EXTRACT(MONTH FROM sales_date)


Applied CASE statements to map months into business quarters (Q1–Q4).

Aggregated revenue and cost to compute profit:

SUM(revenue) - SUM(cost)

CTE Usage

Built intermediate profit datasets using WITH clauses.

Structured logic into readable analytical layers.

Improved modularity and clarity of financial computations.

**3️. Annual & Quarterly Trend Analysis**

Grouped profit by year and quarter.

Isolated Q2 performance across multiple years.

Evaluated seasonal performance variation.

**4️. Regional Performance Benchmarking**

Aggregated profit by cus_country.

Used subqueries to:

Identify maximum profit country

Identify minimum profit country

Applied HAVING clauses for performance filtering.

# Key Insights Enabled

Clear visibility into seasonal profitability trends.

Identification of consistently strong or weak quarters.

Multi-year revenue growth tracking.

Geographic profit concentration analysis.

Recognition of high-performing and underperforming markets.

# Business Impact

This analysis supports:

Strategic expansion planning.

Seasonal sales strategy optimization.

Region-specific pricing or marketing adjustments.

Cost control decisions in low-margin regions.

Executive-level financial reporting.
