# Logistics-Service-Analysis
Practice data cleaning , data handling and missing data create charts and graphs to visualize and understand data.
# Logistics Service Report 2023-2026

An end-to-end analysis of shipment performance, delivery delays and lost revenue, built with SQL and Power BI.

Objective

Find where the logistics operation loses time and revenue, and recommend where to improve first.

Tools

• SQL for data cleaning and preparation (logistic_services.sql)
• Power BI for the dashboard and visuals

Dataset

Shipment-level records from 2023 to 2026, including origin city, shipment status, order value, estimated transit days and delay in delivery.
Source: [https://www.kaggle.com/datasets/shaanvishri/logistics-dataset]

Key Findings

1. Revenue leakage: Lost, returned and cancelled shipments together account for 38% of total order value (31.11M lost, 30.55M returned, 28.08M cancelled). 
2. Origin cities: Los Angeles handles the most shipments (about 1,000+) and also shows the longest estimated transit time.
3. Seasonality: The share of delayed shipments peaks in March (9.80%), with smaller peaks in May (8.94%) and September (8.91%). December is the lowest (7.02%).
4. Data quality: Records drop by about 80% after 2024, and January 2025 is missing. This looks like a data collection change, so 2025-26 trends should be read with caution.

Recommendations

• Investigate the reasons behind returns and cancellations, as they are the most preventable part of the leakage.
• Review capacity and routing at Los Angeles.
• Add staff or carrier capacity ahead of March, May and September.
• Confirm why shipment records dropped after 2024 before relying on recent trends.

Data Cleaning Notes

• Cleaning was done in SQL (see logistic_services.sql).
• Make weight_kg as null where weight_kg<0, extract year,month,weekday from date.
  There is no duplicates value find.
  Have nulls in weight_kg,freight_revenue,and shipment_id I let them as it is.
  Correct datatype from string to date , time, integer , float.
  Make new column name as delay in delivery by subtracting actual delivery to estimated delivery.
  All these cleaning and data handling process done in sql.
Limitations

• 2025-26 data is sparse compared with 2023-24, so monthly and city patterns mix dense and sparse periods.
• Findings show where problems occur, not why. Causes would need further investigation.

Files

• Logistics_Report_Summary.pdf: the final report
• logistic_services.sql: data cleaning queries
• Logistic_Service_Report.pbix: Power BI file
