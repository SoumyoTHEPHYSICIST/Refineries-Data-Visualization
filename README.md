# Refineries-Data-Visualization
Downstream production data of refineries is processed in SQL and Power BI

📊 Dataset Description
Each record in the refinery production dataset contains:

Column Name	Description
RefineryName	Name of the refinery (e.g., Refinery A, Refinery B)
ProductionDate	Date of the production record
CrudeProcessed	Crude oil processed (in barrels)
DieselProduced	Diesel output (in barrels)
PetrolProduced	Petrol output (in barrels)
SulphurContent	Sulphur percentage in output
EnergyConsumption	Energy consumed in production (MWh or other units)

🛠 Workflow
Data Extraction & Cleaning (SQL)
Use the provided SQL scripts to:
Clean raw production data.
Calculate totals and averages.
Remove anomalies and ensure consistent formats.
Data Modelling in Power BI
Import cleaned SQL output into Power BI.

Create calculated columns and DAX measures:
Total Crude Processed
Average Sulphur Content
Refinery Efficiency
Energy Consumption per Barrel
Visualization & Dashboard

KPI cards for quick stats.
Line charts for production and energy trends
Bar charts for refinery comparisons.
Scatter plots for efficiency vs. throughput.
Slicers for filtering by date, refinery, and product type.

📈 Dashboard Features
KPIs
Total Crude Processed (MTD/YTD)
Average Sulphur Content
Average Efficiency
Energy per Barrel

Chart
Crude Processed Over Time (Line chart)
Diesel vs Petrol Production Trends (Line chart)
Refinery Comparison (Clustered bar chart)
Sulphur Content by Refinery (Column chart)
Energy Consumption vs Crude Processed (Scatter plot)

🚀 How to Use
Prerequisites
Power BI Desktop (latest version)
SQL Server / MySQL / PostgreSQL (depending on your data source)


Open a Pull Request.

📜 License
This project is licensed under the MIT License — feel free to use, modify, and distribute it.
