# Energy Access in Sub-Saharan Africa: Electricity and Clean Cooking (2000–2024)
A MySQL exploratory analysis of electricity and clean cooking access across 49 African countries. The project combines World Bank World Development Indicators (WDI) access rates with population estimates to examine national trends, rural–urban disparities, and the estimated number of people without access.
- Data snapshot: downloaded 7 December 2026
- Tools: MySQL 8.0, MySQL Workbench, Excel, Power Query
- Coverage: electricity and population, 2000–2024; clean cooking, 2000–2023
- Geography: 49-country analytical set, including Djibouti; World Bank region labels are preserved rather than rewritten

# Featured finding
<img width="1920" height="1120" alt="deficit_comparison" src="https://github.com/user-attachments/assets/c11fde53-39a8-4791-8fa8-e0f48fd88d26" />
Across the same 46 countries and years (2000–2023), the estimated number of people without electricity rose from 498.53 million to 573.03 million (+14.9%), while the estimated number without clean cooking rose from 611.57 million to 954.26 million (+56.0%). The electricity deficit peaked around 2015 and subsequently declined, whereas the clean cooking deficit continued to rise. These are model-based estimates of people, not direct household counts or causal estimates.

# Key results

| Measure | Period / sample | Result |
| :--- | :--- | :--- |
| Electricity deficit | 2000–2023; balanced 46 countries | 498.53M → 573.03M (+14.9%) |
| Clean cooking deficit | 2000–2023; same 46 countries | 611.57M → 954.26M (+56.0%) |
| Electricity deficit | 2000–2024; balanced 46 countries | 498.53M → 563.22M (+13.0%) |
| Total electricity access | 2024; 49 countries | 58.46% unweighted; 55.12% population-weighted |
| Rural electricity access | 2024; 48 countries | 40.19% unweighted; 33.67% rural-population-weighted |
| Clean cooking access | 2023; 49 countries | 26.52% unweighted; 22.75% population-weighted |
| Estimated people without clean cooking | 2023; 49 countries | 973.32M |

**Interpretation:** National access percentages can improve while the absolute number of people without access increases. Population weighting also lowers the estimated aggregate access rate relative to the simple average across countries. These comparisons describe this analytical sample, not an official World Bank regional aggregate.

## Visualisations

### Historical electricity deficit
<img width="1800" height="1000" alt="electricity_deficit" src="https://github.com/user-attachments/assets/484ff881-67d1-40bf-983b-c5f1c14fa1f2" />

### Historical clean cooking deficit
<img width="1800" height="1000" alt="clean_cooking_deficit" src="https://github.com/user-attachments/assets/7669dce2-04bd-440a-a5f3-f83509b45cf5" />

### Largest electricity deficits in 2024
<img width="1800" height="1160" alt="top10_deficit_2024" src="https://github.com/user-attachments/assets/cb86adaa-fce2-48b4-9c03-48625ae9bf01" />

### Why weighting matters
<img width="1800" height="1080" alt="weighted_vs_unweighted" src="https://github.com/user-attachments/assets/1578fc5d-e5f8-4149-a614-bfb8a97681d3" />

*Charts: World Bank WDI; author's calculations in MySQL, visualised in Excel. Each chart's caption identifies its sample and period.*

## Questions addressed

* How have electricity and clean cooking access rates and absolute access deficits changed?
* Which countries have the largest estimated populations without electricity?
* How do rural and national electricity access rates differ?
* How do population-weighted rates compare with unweighted country averages?
* Do electricity and clean cooking deficits follow similar trajectories when compared on the same country-year panel?

## Data and scope

| WDI indicator | Meaning | Years |
| :--- | :--- | :--- |
| `EG.ELC.ACCS.ZS` | Electricity access, total (% of population) | 2000–2024 |
| `EG.ELC.ACCS.RU.ZS` | Electricity access, rural (% of rural population) | 2000–2024 |
| `EG.ELC.ACCS.UR.ZS` | Electricity access, urban (% of urban population) | 2000–2024 |
| `EG.CFT.ACCS.ZS` | Access to clean fuels and technologies for cooking (% of population) | 2000–2023 |
| `SP.POP.TOTL` | Total population (people) | 2000–2024 |
| Rural population count *(confirm source series code)* | Rural population (people), not rural share (%) | 2000–2024 |

The rural population workbook contains counts of people, not values of `SP.RUR.TOTL.ZS` (rural population as a percentage of total). The source indicator code should be confirmed against the downloaded metadata before final publication.

The 49-country analytical set includes Djibouti, whose original World Bank regional classification is retained in the `countries` table. The balanced comparison excludes Guinea-Bissau, Liberia and South Sudan, leaving 46 countries with complete paired electricity, clean cooking and population observations for 2000–2023.

## Methods

Source exports were reshaped in Excel Power Query into country-year records. Data was loaded into a relational MySQL 8.0 database with primary keys on `(country_code, year)` for observation tables and foreign keys to `countries`.

The core calculations are:

```text
People without electricity = population_total × (1 − electricity_access_pct / 100)
People without clean cooking = population_total × (1 − clean_cooking_access_pct / 100)
Rural people without electricity = rural_population × (1 − rural_access_pct / 100)
Weighted access rate (%) = SUM(population × access_pct) / SUM(population)
```

For rural electricity, the weighting population is rural population. The balanced comparison requires valid data for every year from 2000 through 2023 in both access series and total population. Missing values are not treated as zero.

## Database

**Database:** `ssa_energy_access`

| Table | Key | Records |
| :--- | :--- | :--- |
| `countries` | `country_code` | 49 |
| `electricity_access` | `(country_code, year)` | 1,218 |
| `clean_cooking_access` | `(country_code, year)` | 1,176 |
| `population` | `(country_code, year)` | 1,225 |

The `population` table stores `population_total` and `rural_population` as whole-number counts. Electricity access fields are `access_total`, `access_rural`, and `access_urban`; clean cooking uses `access_total`.

## Data quality and limitations

* The electricity table has seven absent country-year records, corresponding to Liberia, 2000–2006. Absent rows differ from rows containing `NULL`.
* Recorded electricity `NULL` values: `access_total` 9, `access_rural` 143, `access_urban` 0.
* Mauritania has no rural electricity access observation for 2024; the rural-weighted estimate therefore uses 48 countries.
* **Chad, rural electricity, 2024:** The working dataset uses 1.40% instead of the originally reported 100%. This adjustment was reported as verified during data preparation, but the final repository should cite the exact corroborating source and preserve the original value in a cleaning log.
* Access-deficit counts are estimates derived from access percentages and population estimates. They are not direct counts of households or measures of supply reliability, affordability or service quality.
* Clean cooking ends in 2023, whereas electricity extends to 2024. Cross-indicator trend comparisons use a common 2000–2023 balanced panel.
* Income-group metadata represents a classification snapshot and is not treated as a historical income classification.
* World Bank series may be revised; results refer to the stated download snapshot.
* This is descriptive analysis; it does not establish the causes of changes in access.

## Reproduce the analysis

1. Download the WDI series listed above and preserve the source files and metadata.
2. Use Excel Power Query to reshape the data into long-form country-year tables and export CSVs for `countries`, `electricity_access`, `clean_cooking_access`, and `population`.
3. In MySQL Workbench, run `sql/01_database_setup.sql` to create the schema and four tables.
4. Import the cleaned CSV files, loading `countries` before tables that reference it. Confirm headers, data types and blank-to-`NULL` handling.
5. Run `sql/02_data_validation.sql`, then `sql/03_data_exploration.sql`, then `sql/04_population_energy_access.sql`.
6. Export the query results and reproduce the visuals/figures in Excel.

**Reproducibility note:** The source extracts, transformation steps and documented Chad correction must accompany the scripts for a third party to reproduce the exact published values. The steps above describe the workflow; they are not yet a fully automated one-command pipeline.

## Repository layout

```text
SSA-Energy-Access-SQL-Analysis/
├── README.md
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_validation.sql
│   ├── 03_data_exploration.sql
│   └── 04_population_energy_access.sql
├── visuals/
│   ├── electricity_deficit.png
│   ├── clean_cooking_deficit.png
│   ├── top10_deficit_2024.png
│   ├── weighted_vs_unweighted.png
│   └── deficit_comparison.png
├── data/
│   └── README.md
└── results/
    └── key_findings.md
    └── SSA_Energy_Access_Report.pdf
```

## Sources and attribution

* World Bank World Development Indicators
  * Electricity access, total
  * Electricity access, rural
  * Electricity access, urban
  * Clean cooking access
  * Total population

**Data-use note:** Review the licence and attribution terms attached to each downloaded WDI series before redistributing raw or processed source files. No licence for this project's code is asserted here until a `LICENSE` file is selected and added.

## Author

**Godswill Ebuka Ifeanyi** · SQL portfolio project using World Bank energy access data.
