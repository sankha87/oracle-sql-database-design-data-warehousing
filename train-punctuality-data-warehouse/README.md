# Train Punctuality Data Warehouse

## Project Overview

This project was developed as part of the MSc Data Science
programme at Kingston University London.

It demonstrates dimensional data modelling, data warehousing
using Oracle SQL and Oracle APEX, and business intelligence
reporting using Tableau.

## Key Features

- Designed and implemented a star-schema data warehouse.
- Created one fact table and four dimension tables.
- Defined primary and foreign key relationships.
- Validated the database design using sample records.
- Worked with 206,833 railway records and 366 weather records.
- Developed five Tableau visualisations to analyse train
  punctuality, delays, operator performance and weather impacts.

## Star Schema Design

The data warehouse consists of one central fact table
(FactTrainJourney) and four dimension tables:
DimDate, DimOperator, DimWeather and DimRoute.

![Star Schema Diagram](star_schema.png)

## Technologies Used

- Oracle SQL
- Oracle APEX
- Tableau
- Dimensional Data Modelling
- Data Warehousing
- Business Intelligence

## Implementation Note

The Oracle database was validated using sample records.
Tableau visualisations were developed using the source
railway and weather datasets.
