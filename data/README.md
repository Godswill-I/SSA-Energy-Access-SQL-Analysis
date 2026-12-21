# Data Sources and Preparation

This folder documents the datasets used in **Energy Access in Africa: Electricity and Clean Cooking (2000–2024)**. The project analyses a selected set of **49 African countries** using World Bank World Development Indicators (WDI) data downloaded on **7 December 2026**.

The data were prepared in **Microsoft Excel Power Query** and analysed in **MySQL 8.0**. Electricity and population observations extend to 2024; clean cooking observations extend to 2023.

> \*\*Scope note:\*\* The analytical country list includes Djibouti because of its relevance to Mission 300. Its original World Bank regional classification is retained in the country reference table. The resulting 49-country sample should not be described as an official World Bank regional aggregate.

## 1\. Data sources

|Indicator code|Indicator|Unit|Years used|
|-|-|-|-|
|`EG.ELC.ACCS.ZS`|Access to electricity|% of total population|2000–2024|
|`EG.ELC.ACCS.RU.ZS`|Access to electricity, rural|% of rural population|2000–2024|
|`EG.ELC.ACCS.UR.ZS`|Access to electricity, urban|% of urban population|2000–2024|
|`EG.CFT.ACCS.ZS`|Access to clean fuels and technologies for cooking|% of total population|2000–2023|
|`SP.POP.TOTL`|Population, total|People|2000–2024|
|**Rural population count**|Rural population|People|2000–2024|

**Source:** [World Bank World Development Indicators](https://databank.worldbank.org/source/world-development-indicators).

**Rural indicator verification:** The downloaded rural population workbook contains **absolute population counts**, not percentages. Its series code should be checked against the original download metadata before final publication. It is consistent with the definition of `SP.RUR.TOTL` (rural population), **not** `SP.RUR.TOTL.ZS` (rural population as a percentage of total). Do not multiply these rural counts by a rural percentage again.

## 2\. Analytical coverage

* **Countries:** 49 in the country reference table.
* **Electricity:** 2000–2024, with some absent or missing observations.
* **Clean cooking:** 2000–2023.
* **Population:** total and rural counts for 2000–2024.
* **Balanced electricity–clean cooking comparison:** 46 countries with complete paired observations for **every year from 2000 to 2023**.

The three countries excluded from that balanced comparison are:

|Code|Country|
|-|-|
|`GNB`|Guinea-Bissau|
|`LBR`|Liberia|
|`SSD`|South Sudan|

These exclusions apply only to the balanced comparison, not to every analysis in the project.

## 3\. Final datasets and database tables

The prepared CSV extracts correspond to four MySQL tables:

|Suggested CSV file|MySQL table|Key|Loaded records|
|-|-|-|-:|
|`countries.csv`|`countries`|`country\_code`|49|
|`electricity\_access.csv`|`electricity\_access`|`(country\_code, year)`|1,218|
|`clean\_cooking\_access.csv`|`clean\_cooking\_access`|`(country\_code, year)`|1,176|
|`population.csv`|`population`|`(country\_code, year)`|1,225|

### Column dictionary

**`countries`**

|Column|Meaning|
|-|-|
|`country\_code`|Three-letter country code|
|`country\_name`|Country name|
|`region`|World Bank regional classification in downloaded metadata|
|`income\_group`|Income group from the metadata snapshot, **not** a historical annual classification|

**`electricity\_access`**

|Column|Meaning|
|-|-|
|`country\_code`|Country identifier|
|`year`|Observation year|
|`access\_total`|Total electricity access, %|
|`access\_rural`|Rural electricity access, %|
|`access\_urban`|Urban electricity access, %|

**`clean\_cooking\_access`**

|Column|Meaning|
|-|-|
|`country\_code`|Country identifier|
|`year`|Observation year|
|`access\_total`|Clean cooking access, %|

**`population`**

|Column|Meaning|
|-|-|
|`country\_code`|Country identifier|
|`year`|Observation year|
|`population\_total`|Total population, people|
|`rural\_population`|Rural population, people|

Population counts are stored as whole numbers. Percentage fields allow `NULL` for missing observations and are constrained to 0–100 where present.

## 4\. Preparation workflow

1. **Download and preserve sources.** Export the selected WDI indicators and country metadata; keep the original files unchanged.
2. **Reshape in Power Query.** Convert year columns into long-form `country\_code`–`year` observations, retaining missing values rather than replacing them with zero.
3. **Combine electricity series.** Merge total, rural and urban electricity access on **country code and year**, preserving observations where one access series is missing.
4. **Build the country reference.** Reconcile countries appearing in electricity and clean cooking extracts; merge World Bank metadata by country code. Retain Djibouti and its original region label.
5. **Prepare clean cooking.** Keep country code, year and clean cooking access percentage.
6. **Prepare population.** Merge the already-long total and rural population datasets on country code **and year**. Use rural population counts directly.
7. **Validate and export.** Check uniqueness, country coverage, numeric ranges and missingness. Export four UTF-8 CSVs with the headers shown above.
8. **Load into MySQL.** Create the schema, import `countries` first, then load observation tables and run the validation SQL.

The actual transformation steps should be retained in the Power Query workbook or exported as M code if the repository is intended to support exact re-execution of the preparation process.

## 5\. Data quality and documented decisions

|Check or issue|Observed result / handling|
|-|-|
|Duplicate country-year keys|No duplicates reported in the final tables|
|Electricity table coverage|1,218 loaded rows versus 1,225 possible for 49 countries × 25 years|
|Absent electricity rows|Liberia, 2000–2006 (7 absent rows)|
|Electricity `access\_total` nulls|9|
|Electricity `access\_rural` nulls|143|
|Electricity `access\_urban` nulls|0|
|Rural electricity, 2024|Mauritania has no rural access value; 48 countries contribute to the rural estimate|
|Clean cooking|1,176 rows for 49 countries × 24 years|
|Population|1,225 rows for 49 countries × 25 years; rural population does not exceed total population|
|Country matching|Equatorial Guinea (`GNQ`) was reconciled into the reference and electricity data; clean cooking country-code matching returned no unmatched rows|

### Chad rural electricity access, 2024

The working dataset uses **1.40%** for Chad's 2024 rural electricity access rather than the **100%** value initially encountered. This adjustment was reported as verified during preparation. **Before treating the correction as independently reproducible**, retain the original downloaded value, identify the exact corroborating source (file, indicator, year and cell or publication), and document the reason for the change in a cleaning log. A valid 0–100 range check alone cannot identify an implausible in-range value.

### Missing observations

* **Absent row:** A country-year combination does not exist in the table.
* **`NULL` value:** The country-year row exists, but the indicator value is unavailable.
* Neither case is interpreted as zero access.
* Historical comparisons use consistent samples where needed to avoid changes in coverage being mistaken for changes in access.

## 6\. Calculations supported by the data

```text
People without electricity = population\_total × (1 − access\_total / 100)
People without clean cooking = population\_total × (1 − clean\_cooking\_access / 100)
Rural people without electricity = rural\_population × (1 − access\_rural / 100)
Population-weighted access (%) = SUM(population × access\_percentage) / SUM(population)
```

For rural electricity, use **rural population** as the weight. For total electricity and clean cooking, use **total population**. Match both country and year, exclude unavailable access observations, and report the number of countries contributing to each result.

## 7\. Reproducing the data preparation

1. Download the listed WDI series for the project country list and stated years.
2. Download the associated country metadata.
3. Use Power Query to produce the four final tables and CSV exports with the documented column names.
4. Run `sql/01\_database\_setup.sql` from the repository root to create the schema in MySQL Workbench.
5. Import the CSVs using MySQL Workbench's **Table Data Import Wizard**, starting with `countries`.
6. Run `sql/02\_data\_validation.sql` to verify counts, nulls, ranges, duplicates and foreign-key coverage.
7. Run `sql/03\_data\_exploration.sql` and `sql/04\_population\_energy\_access.sql` for the analyses.

**Reproducibility boundary:** Exact replication also requires the same dated source snapshot, the actual Power Query transformations and the documented Chad adjustment. This README does not claim that the full source-to-database pipeline is automated.

## 8\. Sharing and attribution

* Cite the [World Bank WDI source](https://databank.worldbank.org/source/world-development-indicators) and the original indicator pages when reusing the figures.
* Check the licensing and redistribution terms attached to each source indicator before uploading raw or processed WDI datasets to a public repository.
* If source data cannot be redistributed under the applicable terms, provide download instructions and transformation documentation instead.
* Do not include database credentials, private files or local machine paths.

## 9\. Remaining provenance checks

These checks should be resolved or explicitly disclosed before claiming fully reproducible results:

* \[ ] Confirm the exact rural population indicator code from the downloaded metadata.
* \[ ] Record the source evidence supporting the Chad 2024 adjustment.
* \[ ] Preserve or export the Power Query transformation steps.
* \[ ] Reconcile final CSV values with the dated original source extracts.
* \[ ] Confirm the redistribution terms for each dataset before publishing raw data.

\---

**Project author:** Godswill Ebuka Ifeanyi  
**Main project documentation:** [Project README](../README.md)

