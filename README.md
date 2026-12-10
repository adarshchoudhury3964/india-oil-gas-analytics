# india-oil-gas-analytics

MySQL \& Power BI analysis of India Crude Basket Prices and Natural Gas Supply Mix



\# India Crude Basket Price \& Natural Gas Supply Mix (FY12–FY26)



An end-to-end \*\*MySQL + Power BI\*\* analytics project built on official open-source data from the \*\*Petroleum Planning \& Analysis Cell (PPAC)\*\*, Ministry of Petroleum \& Natural Gas, Government of India.



\[dashboard\_screenshot.png]



\---



\## 1. Business Objective

India's energy security sits at the intersection of imported crude oil pricing and domestic natural gas availability. This project integrates \*\*15+ years of monthly Indian Crude Basket (ICB) FOB prices\*\* with \*\*Domestic Net Gas Production and LNG Imports\*\* to answer three core commercial and upstream questions:

\- How has India's domestic natural gas production evolved relative to rising total gas demand?

\- What is India's true \*\*weighted LNG import dependency\*\* across FY12–FY26?

\- How do gas supply and LNG import dynamics behave across different crude oil price regimes?



\---



\## 2. Data Sources \& Preparation

Raw multi-tab government workbooks were reshaped into clean, analysis-ready relational tables:

\- \*\*`india\_crude\_basket\_monthly.csv`\*\* (312 monthly records, April 2000 – March 2026): Monthly Indian Crude Basket FOB price (`$/bbl`) and Sweet/Sour grade ratio (`icb\_ratio`).

&#x20; - Source: \[PPAC International Prices of Crude Oil (Indian Basket)](https://ppac.gov.in/prices/international-prices-of-crude-oil)

\- \*\*`india\_natural\_gas\_monthly.csv`\*\* (180 monthly records, April 2011 – March 2026): Monthly Net Domestic Production, LNG Imports, and Total Consumption (`MMSCM`).

&#x20; - Source: \[PPAC Natural Gas Consumption \& LNG Imports](https://ppac.gov.in/natural-gas/consumption)



\*(Note: Monthly gas figures were extracted and unpivoted across 15 individual `Month wise` financial-year sheets to build a continuous chronological time series.)\*



\---



\## 3. Technical Workflow (MySQL + Power BI)



\### SQL Data Engineering (`india\_oil\_gas\_analysis.sql`)

\- Built a relational schema (`india\_oil\_gas`) with two separate tables: `crude\_basket\_prices` and `natural\_gas\_consumption`.

\- Executed an \*\*`INNER JOIN`\*\* on `month\_date` to align the overlapping 180-month window (FY12–FY26) without introducing pre-2011 `NULL` gas values.

\- Engineered a \*\*`CASE WHEN`\*\* segmentation (`price\_regime`) categorizing months into \*\*High Price (≥ $90/bbl)\*\*, \*\*Moderate Price ($60–$89/bbl)\*\*, and \*\*Low Price (< $60/bbl)\*\*.

\- Saved the integrated output as a reusable SQL View (`vw\_india\_oil\_gas\_monthly`) for downstream BI reporting.



\### Power BI \& DAX Modeling (`India\_crude\_price\_history.pbix`)

\- \*\*KPI Summary Cards:\*\* Average Indian Crude Basket (`$75.92/bbl`), Total Gas Demand (`902.54K MMSCM`), and Weighted LNG Import Dependency (`\~44%`).

\- \*\*Dynamic DAX Measure:\*\* Computed true volume-weighted import dependency rather than a simple average of monthly percentages:

&#x20; ```dax

&#x20; Weighted LNG Dependency % =

&#x20; DIVIDE(

&#x20;     SUM('india\_oil\_gas\_view csv'\[lng\_import\_mmscm]),

&#x20;     SUM('india\_oil\_gas\_view csv'\[total\_consumption\_mmscm]),

&#x20;     0

&#x20; )

