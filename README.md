# COVID-19 Data Exploration (SQL)

## Overview

This project uses SQL and DuckDB to explore global COVID-19 data. The goal is to analyze trends in COVID-19 cases, deaths, infection rates, and vaccinations across different countries and continents.

The project focuses on combining datasets, performing exploratory data analysis, and using SQL queries to identify trends and patterns in the data.

## Tools & Technologies

- **SQL:** Data querying, manipulation, and analysis.
- **DuckDB:** Database management and SQL execution.
- **CSV:** Source data files.

## Data Source

The data used in this project comes from [Our World in Data (OWID)](https://ourworldindata.org/covid-deaths), which collects and publishes global COVID-19 statistics.

I downloaded the compact COVID-19 dataset and separated the relevant information into two CSV files for analysis.

- **Original Dataset:** [OWID Compact COVID-19 Dataset](https://catalog.ourworldindata.org/garden/covid/latest/compact/compact.csv)
- **Documentation:** [OWID COVID-19 Data Documentation](https://docs.owid.io/projects/etl/api/covid/)

### Datasets

- `covid_deaths.csv`: Contains COVID-19 cases, deaths, population, and related statistics.
- `covid_Vaccinations.csv`: Contains COVID-19 vaccination data across countries and dates.

## Analysis & Questions Explored

The project explores several questions using SQL:

1. What percentage of reported COVID-19 cases resulted in death?
2. What percentage of a country's population contracted COVID-19?
3. Which countries had the highest infection rates relative to population?
4. Which countries had the highest death rates per 100,000 people?
5. Which continents recorded the highest death counts?
6. How did vaccination rates change over time across different countries?

## SQL Skills Demonstrated

- Importing CSV files into DuckDB using `read_csv()`
- Combining datasets using `LEFT JOIN`
- Filtering and sorting data using `WHERE` and `ORDER BY`
- Aggregate functions such as `SUM()` and `MAX()`
- Common Table Expressions (CTEs)
- Window functions and rolling totals
- Temporary tables
- Creating and querying SQL views
- Calculating percentages and population-level metrics
- Data validation and troubleshooting

## Project Structure

```text
COVID_Analytics/
│
├── Data/
│   ├── covid_deaths.csv
│   └── covid_Vaccinations.csv
│
├── database/
│   └── covid_analysis.duckdb
│
├── sql/
│   └── PortfolioProject.sql
│
├── .gitignore
└── README.md
