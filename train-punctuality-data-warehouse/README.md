
# Train Punctuality Data Warehouse

## Project Overview

This project was developed as part of the MSc Data Science programme at Kingston University London.

It demonstrates dimensional data modelling, data warehousing using Oracle SQL and Oracle APEX, SQL-based analytical reporting, and interactive business intelligence dashboard development using Tableau.

The project focuses on analysing railway punctuality, journey delays, route performance, operator performance and weather conditions.

## Key Features

- Designed and implemented a star-schema data warehouse.
- Created one fact table and four dimension tables.
- Defined primary and foreign key relationships.
- Validated the database design using sample records.
- Worked with 206,833 railway records and 366 weather records.
- Developed 10 SQL analytical queries for train punctuality analysis.
- Applied SQL joins, aggregation, grouping and analytical techniques.
- Developed six Tableau visualisations to explore railway punctuality and delay patterns.
- Designed an interactive Tableau dashboard with four key performance indicators (KPIs).
- Implemented an operator filter for interactive data exploration.

## Star Schema Design

The data warehouse consists of one central fact table (FactTrainJourney) and four dimension tables:

| Table | Type | Description |
|---|---|---|
| FactTrainJourney | Fact | Train journey and delay information |
| DimDate | Dimension | Date-related attributes |
| DimOperator | Dimension | Railway operator information |
| DimRoute | Dimension | Railway route information |
| DimWeather | Dimension | Weather-related attributes |

![Star Schema Diagram](star_schema.png)

## Dataset

The project used:

- 206,833 railway records
- 366 weather records

Sample records exported from Oracle APEX are available in the [data directory](data/).

## SQL Implementation

The SQL scripts include table creation, primary and foreign key constraints, and analytical queries.

| SQL Script | Description |
|---|---|
| [01_dimdate.sql](sql/01_dimdate.sql) | Date dimension table |
| [02_dimoperator.sql](sql/02_dimoperator.sql) | Operator dimension table |
| [03_dimroute.sql](sql/03_dimroute.sql) | Route dimension table |
| [04_dimweather.sql](sql/04_dimweather.sql) | Weather dimension table |
| [05_facttrainjourney.sql](sql/05_facttrainjourney.sql) | Fact table and foreign key constraints |
| [06_analytical_queries.sql](sql/06_analytical_queries.sql) | SQL analytical queries |

## SQL Analytical Queries and Results

Ten analytical queries were developed to explore train punctuality and journey delays across multiple dimensions.

| No. | Analysis | Results |
|---|---|---|
| 01 | Total journey and delay statistics | [View Results](screenshots/01_total_journey_delay_statistics.png) |
| 02 | Route delay analysis | [View Results](screenshots/02_route_delay_analysis.png) |
| 03 | Operator delay analysis | [View Results](screenshots/03_operator_delay_analysis.png) |
| 04 | Weather delay analysis | [View Results](screenshots/04_weather_delay_analysis.png) |
| 05 | Monthly delay analysis | [View Results](screenshots/05_monthly_delay_analysis.png) |
| 06 | Day-of-week delay analysis | [View Results](screenshots/06_day_of_week_delay_analysis.png) |
| 07 | Delay severity analysis | [View Results](screenshots/07_delay_severity_analysis.png) |
| 08 | Route delay ranking | [View Results](screenshots/08_route_delay_ranking.png) |
| 09 | Delay percentage analysis | [View Results](screenshots/09_delay_percentage_analysis.png) |
| 10 | Multidimensional journey analysis | [View Results](screenshots/10_multidimensional_journey_analysis.png) |

### Sample SQL Analysis Results

#### Route Delay Analysis

![Route Delay Analysis](screenshots/02_route_delay_analysis.png)

#### Operator Delay Analysis

![Operator Delay Analysis](screenshots/03_operator_delay_analysis.png)

#### Weather Delay Analysis

![Weather Delay Analysis](screenshots/04_weather_delay_analysis.png)

## Tableau Dashboard

An interactive business intelligence dashboard titled **Rail Punctuality & Weather Analysis** was developed using the source railway and weather datasets.

The dashboard provides an overview of railway punctuality, delay severity, seasonal trends, weather conditions and operator performance.

### Dashboard Preview

![Rail Punctuality and Weather Analysis Dashboard](tableau/rail_punctuality_dashboard.png)

### Key Performance Indicators (KPIs)

| KPI | Value |
|---|---:|
| Total Train Records | 206,833 |
| Average Train Delay | 6.78 minutes |
| On-Time Percentage | 37.06% |
| Severe Delay Percentage | 0.58% |

### Dashboard Visualisations

| Visualisation | Purpose |
|---|---|
| Monthly Average Train Delay | Identifies monthly trends and seasonal variations in train delays |
| Train Delay Distribution | Examines the distribution of journeys across delay severity categories |
| Average Delay by Weather Condition | Compares average delays under different weather conditions |
| Temperature vs Train Delay | Explores the relationship between average temperature and train delays |
| Average Delay by Origin Station | Compares average delays across origin stations |
| Train Delay by Operator and Weather | Uses a heatmap to compare operator performance under different weather conditions |

### Interactive Features

- Operator-based filtering
- KPI summary cards
- Interactive charts and tooltips
- Colour-coded delay severity categories
- Operator and weather performance heatmap

### Tableau Workbook

The packaged Tableau workbook can be downloaded and opened using Tableau Public or Tableau Desktop.

- [Download Tableau Packaged Workbook (.twbx)](tableau/Rail_Punctuality_Analysis.twbx)
- [View Dashboard Image](tableau/rail_punctuality_dashboard.png)

## Key Analytical Findings

Based on the Tableau dashboard:

- The analysis covers 206,833 railway records.
- The overall average train delay was 6.78 minutes.
- Approximately 37.06% of train records were classified as on time.
- Approximately 49.04% of train records fell within the 0–15 minute delay category, excluding on-time records.
- Approximately 13.32% fell within the 15–30 minute delay category.
- Severe delays accounted for approximately 0.58% of train records.
- December recorded the highest monthly average delay, at approximately 20 minutes.
- Heatwave conditions were associated with the highest average delay among the weather categories.
- Average delays across origin stations were relatively consistent.

These findings describe patterns within the analysed dataset. They do not establish a causal relationship between weather conditions and railway delays.

## Repository Structure

```text
train-punctuality-data-warehouse/
├── data/
│   ├── README.md
│   ├── dimdate.csv
│   ├── dimoperator.csv
│   ├── dimroute.csv
│   ├── dimweather.csv
│   └── facttrainjourney.csv
├── screenshots/
│   └── SQL analytical query results
├── sql/
│   ├── 01_dimdate.sql
│   ├── 02_dimoperator.sql
│   ├── 03_dimroute.sql
│   ├── 04_dimweather.sql
│   ├── 05_facttrainjourney.sql
│   └── 06_analytical_queries.sql
├── tableau/
│   ├── Rail_Punctuality_Analysis.twbx
│   └── rail_punctuality_dashboard.png
├── star_schema.png
└── README.md
```

## Technologies Used

- Oracle SQL
- Oracle APEX
- Tableau
- Dimensional Data Modelling
- Data Warehousing
- Business Intelligence
- CSV Data

## Skills Demonstrated

- Relational database design
- Star-schema modelling
- Primary and foreign key constraints
- SQL joins and aggregations
- Multidimensional data analysis
- Data validation
- Analytical reporting
- Business intelligence and data visualisation
- Interactive dashboard development
- KPI development and reporting
- Exploratory data analysis
- Data storytelling

## Implementation Note

The Oracle database was validated using sample records. The SQL analytical queries demonstrate the analytical capabilities of the data warehouse.

The Tableau dashboard was developed using the source railway and weather datasets rather than the sample records stored in Oracle APEX.

Consequently, the sample SQL query results and the Tableau dashboard statistics represent different data volumes and are not directly comparable.

## Author

Sankhadeep Pujaru

MSc Data Science | Kingston University London
