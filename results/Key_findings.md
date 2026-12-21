# Key Findings: Energy Access in Africa (2000–2024)

**Project:** [Energy Access in Africa: Electricity and Clean Cooking](../README.md)  
**Author:** Godswill Ifeanyi  
**Source:** World Bank World Development Indicators (WDI), data downloaded 7 December 2026  
**Analysis:** MySQL 8.0; population-based deficit estimates and country-level access rates

> **Reading guide:** All people-without-access figures are **estimates**, calculated by applying WDI access percentages to population estimates. They are not direct counts of households. Country coverage and endpoint years differ across some measures; the comparison of electricity with clean cooking uses the **same 46 countries over 2000–2023**.

## Executive summary

- In the balanced **46-country** comparison, the estimated number of people without electricity rose from **498.53 million (2000)** to **573.03 million (2023)**, an increase of **74.50 million (+14.9%)**.
- Across those **same countries and years**, the estimated number without clean cooking rose from **611.57 million** to **954.26 million**, an increase of **342.69 million (+56.0%)**.
- The electricity deficit peaked around **2015** and subsequently declined, whereas the clean cooking deficit continued to rise in the series shown.
- In **2024**, the **49-country** population-weighted electricity access rate was **55.12%**, below the unweighted country mean of **58.46%**.
- Rural electricity access in **2024** was **33.67% rural-population-weighted** versus **40.19% unweighted**, based on **48 countries** with available rural access data.
- In **2023**, the **49-country** population-weighted clean cooking access rate was **22.75%**, compared with an unweighted mean of **26.52%**.

![Balanced electricity and clean cooking access deficits, 2000–2023](../visuals/deficit_comparison.png)

*Source: World Bank WDI; author's calculations. Balanced panel of 46 countries with complete paired observations, 2000–2023.*

## 1. Electricity access: rates improved, but the absolute deficit remained large

Across **46 countries** with comparable endpoint observations, mean national electricity access increased from **28.34% in 2000** to **60.44% in 2024**, a gain of **32.10 percentage points**. These are **unweighted country averages**, not population-weighted regional access rates.

Over the same **46-country** sample, the estimated number of people without electricity increased from **498.53 million** to **563.22 million** between 2000 and 2024, a rise of **64.69 million (+13.0%)**. The annual trend peaked around 2015 and declined thereafter, so the endpoint increase does not mean the deficit rose every year.

![Electricity access deficit trend, 46-country balanced sample](../visuals/electricity_deficit.png)

### Largest estimated electricity deficits in 2024

| Rank | Country | Electricity access | Estimated people without electricity |
|---:|---|---:|---:|
| 1 | Nigeria | 62.50% | 87.25M |
| 2 | Democratic Republic of the Congo | 22.50% | 84.69M |
| 3 | Ethiopia | 56.60% | 57.31M |
| 4 | Tanzania | 52.40% | 32.63M |
| 5 | Uganda | 55.30% | 22.36M |

Across all **49 countries** with valid total electricity estimates in 2024, the estimated number without electricity was **579.41 million**. This **49-country total is not directly interchangeable** with the 46-country historical endpoint of 563.22 million.

![Top ten countries by estimated population without electricity, 2024](../visuals/top10_deficit_2024.png)

**Interpretation:** Country rankings based on access percentages alone can conceal large absolute needs in populous countries. These figures identify the scale of estimated deficits, not the cost or feasibility of extending access.

## 2. Rural electricity: a particularly large access gap

In **2024**, rural electricity access averaged **40.19%** across **48 countries** with available data. When weighted by each country's rural population, the rate was **33.67%**, **6.52 percentage points lower**.

The estimated number of rural residents without electricity across those **48 countries** was **476.71 million** in 2024.

| Rank | Country | Rural access | Estimated rural residents without electricity |
|---:|---|---:|---:|
| 1 | Nigeria | 23.50% | 65.90M |
| 2 | Democratic Republic of the Congo | 1.00% | 59.78M |
| 3 | Ethiopia | 44.80% | 55.68M |
| 4 | Tanzania | 33.70% | 29.01M |
| 5 | Niger | 10.80% | 19.76M |

**Coverage limitation:** Mauritania's rural electricity access observation is missing for 2024, so the rural deficit is based on **48**, not 49, countries. It should not be subtracted directly from the 49-country total electricity deficit to infer an urban deficit.

An earlier endpoint-balanced rural–urban analysis covered **34 countries** and found that the mean urban–rural gap narrowed by **4.76 percentage points** between 2000 and 2024, ending at **37.62 percentage points**. This smaller sample is **not representative of all 49 countries by default**; missing historical rural observations affect which countries enter the comparison.

**Interpretation:** Population weighting reveals lower rural access than the simple country average, indicating that larger rural populations are concentrated in lower-access settings within this sample.

## 3. Clean cooking: the estimated deficit continued to grow

Across the full **49-country** sample, the unweighted mean clean cooking access rate increased from **15.28% (2000)** to **26.52% (2023)**, a gain of **11.24 percentage points**.

However, the estimated population without clean cooking increased from **621.71 million** in 2000 to **973.32 million** in 2023, approximately **351.62 million (+56.6%)** more people. Both totals use the same 49 countries. The last-person difference between alternative SQL outputs can arise from rounding each country before summing versus rounding the sum once; the published chart uses millions rounded to two decimal places.

![Clean cooking deficit trend, 49-country sample](../visuals/clean_cooking_deficit.png)

### Largest estimated clean cooking deficits in 2023

| Rank | Country | Clean cooking access | Estimated people without clean cooking |
|---:|---|---:|---:|
| 1 | Nigeria | 26.20% | 168.18M |
| 2 | Ethiopia | 7.10% | 119.55M |
| 3 | Democratic Republic of the Congo | 5.00% | 100.50M |
| 4 | Tanzania | 9.80% | 60.09M |
| 5 | Uganda | 1.80% | 47.78M |

**Interpretation:** Improvements in the share of people with access have not translated into a falling absolute clean cooking deficit across this sample. The pattern is consistent with population growth offsetting gains in access coverage; this descriptive analysis does not identify causal mechanisms.

## 4. Population weighting changes the picture

| Access indicator | Year | Countries | Unweighted country mean | Population-weighted rate | Difference |
|---|---:|---:|---:|---:|---:|
| Total electricity | 2024 | 49 | 58.46% | 55.12% | −3.34 pp |
| Rural electricity | 2024 | 48 | 40.19% | 33.67% | −6.52 pp |
| Clean cooking | 2023 | 49 | 26.52% | 22.75% | −3.77 pp |

*pp = percentage points. Rural electricity is weighted by **rural population**; the other two indicators are weighted by **total population**.*

![Weighted versus unweighted energy access rates](../visuals/weighted_vs_unweighted.png)

**Interpretation:** The unweighted statistic describes the average national access rate, treating each country equally. The weighted statistic estimates access across the combined population of countries with valid observations. The measures answer different questions; neither should be mislabeled as an official regional figure.

## 5. Balanced electricity versus clean cooking comparison

The strongest direct comparison requires **complete electricity, clean cooking and population observations for every year from 2000 to 2023**. This yields **46 countries**; **Guinea-Bissau, Liberia and South Sudan** are excluded from this particular panel.

| Indicator | 2000 | 2023 | Absolute change | Percentage change |
|---|---:|---:|---:|---:|
| Estimated people without electricity | 498.53M | 573.03M | +74.50M | +14.9% |
| Estimated people without clean cooking | 611.57M | 954.26M | +342.69M | +56.0% |

The gap between the two estimated deficits widened from **113.04 million** in 2000 to **381.23 million** in 2023. This comparison is internally consistent because it uses the same countries, years and population estimates. It does **not** imply that people without electricity and people without clean cooking are mutually exclusive groups.

**Main takeaway:** The electricity deficit fell after its mid-2010s peak, while the clean cooking deficit continued upward. Clean cooking therefore represents a distinct and persistent challenge even where electrification rates improve.

## 6. Methods and interpretation safeguards

### Calculation formulas

```text
People without electricity = population_total × (1 − access_total / 100)
People without clean cooking = population_total × (1 − clean_cooking_access / 100)
Rural people without electricity = rural_population × (1 − access_rural / 100)
Weighted access (%) = SUM(population × access_percentage) / SUM(population)
```

Population and access observations are matched on **country code and year**. Missing access rates are excluded, **not treated as zero**. The rural population dataset contains counts of people, not rural percentages.

### Limitations

- **Different end years:** Electricity and population extend to 2024; clean cooking extends to 2023.
- **Different sample sizes:** Single-indicator results use available observations; direct cross-indicator trends use the balanced 46-country sample.
- **Missing rural data:** Mauritania has no rural access value in 2024; earlier years have additional rural missingness.
- **Estimation uncertainty:** Access deficits are calculated from WDI access percentages and population estimates. They are not observed counts of households or a measure of electricity reliability, affordability or service quality.
- **Data revision and cleaning:** WDI estimates can be revised. The project uses a stated download snapshot. The 2024 Chad rural electricity value was adjusted to 1.40% during preparation; the exact corroborating source should be preserved in the cleaning log.
- **Geography:** The selected 49 countries include Djibouti; this is a project-defined sample, not an official World Bank regional total.
- **No causal inference:** These findings describe trends and associations, not the causes of access changes.

## 7. Where to find the supporting work

- [Main project README](../README.md)
- [Data sources and preparation](../data/README.md)
- [Database setup](../sql/01_database_setup.sql)
- [Data validation](../sql/02_data_validation.sql)
- [Exploratory analysis](../sql/03_data_exploration.sql)
- [Population and deficit analysis](../sql/04_population_energy_access.sql)

**Source:** [World Bank World Development Indicators](https://databank.worldbank.org/source/world-development-indicators). All numerical findings are the author's MySQL calculations from the project dataset.
