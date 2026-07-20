# Project Title

Retail Sales Performance Analysis

# Overview

This project simulates a retail sales analytics workflow — from raw transactional data to a decision-ready executive dashboard. It covers the full pipeline: data cleaning (Python), business-question querying (SQL), and visualization (Power BI).

# Problem statement

Analyze sales performance across regions, categories, products, and customer segments to identify revenue drivers, profitability gaps, and operational bottlenecks (shipping time, discounting behavior).

# Dataset

The dataset contains about 55,000 transactions records from Jan 2022 – Dec 2025, including details such as OrderID, OrderDate, ShipDate, ShipMode, CustomerID, CustomerName, Segment, Region, City, Country, Category, SubCategory, Product, Quantity, UnitPrice, DiscountPct, Sales, Profit, OrderPriority, Returned.

# Tools and Technologies

python (Pandas, numpy)
SQL (SQL Queries)
PowerBI (Power Query Editor, Visulization)

# Steps Performed

* Data cleaning and preprocessing using Python (Pandas).
* Handled missing values and removed duplicates.
* Converted date columns for time-based analysis.
* Performed SQL analysis to extract business insights.
* Built interactive Power BI dashboard for visualization.

# Key Insights

* Total revenue reached ₹1,850.85M across 55K orders, with an AOV of ₹33.65K.
* Average shipping time across all orders was 3.17 days.
* Electronics is the dominant category, contributing 59.54% of total sales — over 23x higher than the lowest category, Clothing.  Diversify marketing/inventory investment into underperforming categories (Clothing, Home & Kitchen) to reduce dependency risk on a single category.
* Sales showed a clear seasonal upswing starting June 2022, rising ~34.5% over the following 6 months, plan inventory pre-stocking, staffing, and warehouse capacity 2–3 months ahead of the Oct–Dec peak, instead of reacting to demand after it hits.
* Consumer segment drives the largest share of sales (~₹1.00bn), more than double the next-largest segment (Corporate). Prioritize retention and loyalty programs for the Consumer segment.
* Regional sales are fairly evenly distributed (~19–20.5% each across South, West, North, Central, East) — no single region dominates.
* Laptops is the top-performing sub-category by sales (₹0.62bn), ahead of Mobiles (₹0.46bn).


# Business Impact

This analysis helps businesses identify high-performing products, optimize pricing and discount strategies, and focus on underperforming regions, segment to improve overall Revenue.

# Dashboard

Interactive Power BI dashboard showcasing Use KPI cards (average shipping days, AOV), bar charts (sales by segment, sales by category), line chart (monthly sales and discount) to track performance. Add donut charts (sales by region), and slicers (shipmode and city) for deeper interactive analysis.