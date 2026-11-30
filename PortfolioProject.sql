                                /*1. IMPORTING DATA*/

-- Creating Table that describes covid deaths....
-- Creating Table that describes covid deaths
CREATE OR REPLACE TABLE covid_deaths AS
SELECT *
FROM read_csv(
    'Data/covid_deaths.csv',
    header = TRUE,
    quote = '"',
    escape = '"'
);
-- Creating Table that describes covid vaccinations....
CREATE OR REPLACE TABLE covid_Vaccinations AS
--SELECT * REPLACE (strptime(date, '%m/%d/%Y')::DATE AS date)
FROM read_csv(
    'Data/covid_Vaccinations.csv',
    header = TRUE,
    quote = '"',
    escape = '"'
);
-- Create table that describes both covid deaths and vaccinations....
Create or replace table Universal AS
Select *
FROM covid_deaths As A
Left Join covid_Vaccinations AS B
Using (location, date);


                                /*1. DATA EXPLORATION*/

-- =================================================================================================================================================================================================================                              
-- [Section 1.1]Looking at Total Cases vs. Total Deaths
-- Shows the likelyhood of dying if you contract covid in your country
-- =================================================================================================================================================================================================================
-- Issue: The CSV header was mislabeled; the column named total_deaths actually held total_cases_per_million, giving impossible death rates (e.g., 1155%).
-- Diagnosis: Traced values row by row and found the real total_deaths data sitting under the new_cases_smoothed_per_million header (position 12).
-- Fix: Corrected the CSV header to match the actual data order and re-imported, so total_deaths now holds real death counts.
SELECT location, date, total_cases,
       new_cases_smoothed_per_million AS actual_total_deaths,
       new_cases_smoothed_per_million * 100.0 / NULLIF(total_cases, 0) AS Percentage_Death_per_reportedCase
FROM covid_deaths
WHERE location = 'United States'
order by 1,2;
-- =================================================================================================================================================================================================================
--[Section 1.3] Looking at Total Cases vs. Population
-- Shows what percentage of the population contracted covid

Select location, date, total_cases, population, (total_cases/population)*100.0 AS Percent_Population_Infected
From covid_deaths
Where location = 'United States'
order by 1,2;
-- =================================================================================================================================================================================================================
--[Section 1.4] Looking at countries with highest infection rate compared to population
Select location, population, MAX(total_cases) AS Highest_Infection_Count_Per_Country,  MAX(total_cases * 100.0 / population) AS Percent_Population_Infected
From covid_deaths
group by location, population
ORDER BY Percent_Population_Infected DESC;
-- =================================================================================================================================================================================================================
--[Section 1.5] Showing the countries with the Highest Death Count per Population
-- Shows COVID deaths per 100,000 people, so countries of different sizes can be compared fairly
Select location, population, MAX(new_cases_smoothed_per_million / (population / 100000.0)) AS Deaths_Per_100_Thousand_People
From covid_deaths
group by location, population
ORDER BY Deaths_Per_100_Thousand_People DESC;
-- =================================================================================================================================================================================================================
--[Section 1.6] Showing the continents witht he highest death counts
SELECT continent, SUM(Country_Deaths) AS Death_Count
FROM (
    SELECT continent, location, MAX(new_cases_smoothed_per_million) AS Country_Deaths
    FROM Universal
    WHERE continent IS NOT NULL
    GROUP BY continent, location
) AS t
GROUP BY continent
ORDER BY Death_Count DESC;
/*SELECT continent, SUM(new_deaths) AS Death_Count
FROM Universal
WHERE continent IS NOT NULL
GROUP BY continent
ORDER BY Death_Count DESC;*/

-- =================================================================================================================================================================================================================
--[Section 1.7] Showing percentage of deaths per 100 cases across the world
SELECT SUM(new_cases) AS total_cases,
       SUM(new_deaths) AS total_deaths,
       SUM(new_deaths) * 100.0 / NULLIF(SUM(new_cases), 0) AS DeathPercentage
FROM Universal
WHERE continent IS NOT NULL;
-- =================================================================================================================================================================================================================
--[Section 1.8] Looking at Total Population vs Vaccinations
-- USE CTE
WITH PopvsVac AS (
    SELECT continent, location, date, population,
           TRY_CAST(new_vaccinations AS DOUBLE) AS new_vaccinations,
           SUM(TRY_CAST(new_vaccinations AS DOUBLE)) OVER (PARTITION BY location ORDER BY date) AS RollingPeopleVaccinated
    FROM Universal
    WHERE continent IS NOT NULL AND new_vaccinations is not null
)
SELECT *, RollingPeopleVaccinated * 100.0 / population AS PercentVaccinated
FROM PopvsVac;

-- Use  TEMP TABLE
DROP TABLE IF EXISTS PercentPopulationVaccinated;
CREATE TEMP TABLE PercentPopulationVaccinated (
    continent VARCHAR,
    location VARCHAR,
    date TIMESTAMP,
    population NUMERIC,
    new_vaccinations NUMERIC,
    RollingPeopleVaccinated NUMERIC
);
INSERT INTO PercentPopulationVaccinated
SELECT continent, location, date, population,
       TRY_CAST(new_vaccinations AS DOUBLE),
       SUM(TRY_CAST(new_vaccinations AS DOUBLE)) OVER (PARTITION BY location ORDER BY date)
FROM Universal
WHERE continent IS NOT NULL AND new_vaccinations IS NOT NULL;

SELECT *, RollingPeopleVaccinated * 100.0 / population AS PercentVaccinated
FROM PercentPopulationVaccinated;


-- Creating view to store data for later visualization
Create or Replace view PercentPopulationVaccinated as
SELECT 
    continent,
    location, 
    date, 
    population,
    TRY_CAST(new_vaccinations AS DOUBLE),
    SUM(TRY_CAST(new_vaccinations AS DOUBLE)) 
    OVER (PARTITION BY location ORDER BY date)
    AS RollingPeopleVaccinated 
FROM Universal
WHERE continent IS NOT NULL 
AND new_vaccinations IS NOT NULL;

Select *
From PercentPopulationVaccinated;

