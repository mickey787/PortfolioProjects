# COVID-19 Data Exploration (SQL)

## Overview
This project uses SQL and DuckDB to explore global COVID-19 data. The goal is to understand trends in COVID-19 cases, deaths, infection rates, and vaccinations across different countries and continents.

## Tools Used
- **SQL:** Querying, joining, and analyzing data.
- **DuckDB:** Importing, storing, and managing datasets.
- **CSV:** Source data files.

## Datasets
- `covid_deaths.csv`: Contains COVID-19 cases, deaths, population, and related statistics.
- `covid_Vaccinations.csv`: Contains COVID-19 vaccination data.

## Questions Explored
- What percentage of reported COVID-19 cases resulted in death?
- What percentage of a country's population contracted COVID-19?
- Which countries had the highest infection rates?
- Which countries had the highest death rates per 100,000 people?
- Which continents had the highest death counts?
- How did vaccination rates change over time?

## SQL Skills Demonstrated
- Importing CSV files into DuckDB
- Joining multiple datasets
- Filtering and sorting data
- Aggregate functions (SUM, MAX)
- Common Table Expressions (CTEs)
- Window functions and rolling totals
- Temporary tables and views
- Calculating percentages and rates

## Project Structure

```text
COVID_Analytics/
├── Data/
│   ├── covid_deaths.csv
│   └── covid_Vaccinations.csv
├── database/
│   └── covid_analysis.duckdb
├── sql/
│   └── PortfolioProject.sql
└── README.md
