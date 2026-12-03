# Sales & Regional Category Growth Analytics — PT Sejahtera Bersama

**Bank Muamalat Business Intelligence Analyst Project-Based Internship Program — BI Analyst Final Task | Google BigQuery & Looker Studio**

---

## Executive Overview

**Sales & Regional Category Growth Analytics** is an end-to-end business intelligence case study built for **PT Sejahtera Bersama**, evaluating **3,339 orders** and **11,654 sold units** across **7 product categories** and regional city markets from **January 1, 2020 to December 31, 2021**. Using **Google BigQuery** for data modeling and analytical querying alongside a two-page **Looker Studio** reporting suite, the project translates raw transaction records into clear commercial insights on revenue concentration, unit volume dynamics, city-level performance, monthly seasonality, and year-over-year category shifts.

---

## Project Scope

- **Time Horizon & Scale:** Two-year transaction window (`2020-01-01` to `2021-12-31`) covering **3,339 orders**, **$1,754,750.57** in total sales, **11,654** total units, a **$525.53** Average Order Value (AOV), and **3.49** average units per order.
- **Product & Mix Dimensions:** Full coverage across all seven categories (`Robots`, `Drones`, `Robot Kits`, `Drone Kits`, `Training Videos`, `eBooks`, and `Blueprints`), comparing dollar sales against unit volume, category share, and `2020` versus `2021` performance.
- **Geographic Scope:** City-level sales and quantity performance across top-performing markets (`Washington`, `Houston`, `Sacramento`, `San Diego`, `Albany`, `Springfield`, `Miami`, `Atlanta`, and `Chicago`).
- **Reporting Architecture:** Separated into two dedicated views so stakeholders can read core performance answers without visual clutter while exploring time-series and mix behavior in depth:
  - **Page 1 — Sales Performance:** Headline KPIs, total sales and quantity by category, top 7 cities by sales and quantity, and Top 5 categories for sales and unit volume.
  - **Page 2 — Time & Mix Exploration:** Supporting scorecards (`Total Quantity: 11,654`, `Average Order Value: $525.53`, `Average Units per Order: 3.49`), side-by-side monthly trends (`2020-01` to `2021-12`), category share donut charts, and a `2020` vs. `2021` category comparison.

---

## Tech Stack & Tools

- **Google BigQuery:** Used for data validation, relational joins, metric aggregation, and analytical querying across transaction records.
- **Looker Studio:** Used to build a two-page executive reporting suite (`1600 x 900 px` widescreen layout) covering core sales performance (**Page 1**) and time-series, mix, and year-over-year exploration (**Page 2**).
- **SQL:** Used to structure clean aggregations, validate totals across dimensions, and support consistent metric definitions across charts.

---

## Workflow & Methodology

1. **Data Audit & Relational Modeling (Google BigQuery):** Validated transaction granularity, key integrity, date coverage (`2020-01-01` to `2021-12-31`), and relational joins across customer, product, category, and order records to establish a reliable analytical foundation.
2. **Metric Definition & Analytical Querying:** Standardized core business metrics (`Total Sales`, `Total Quantity`, `Order Count`, `Average Order Value`, `Average Units per Order`, category share percentages, and `2020` vs. `2021` comparisons) to ensure full numerical alignment across tables and visuals.
3. **Dashboard Design & Layout Refinement (Looker Studio):** Built **Page 1** (`Sales Performance`) on a `1600 x 900 px` widescreen canvas for immediate question-by-question clarity, and **Page 2** (`Time & Mix Exploration`) to pair monthly sales and quantity trends side by side alongside category mix and annual growth comparisons.
4. **Quality Audit & Executive Synthesis:** Standardized axis titles, legends, page names, and number formatting, then distilled chart findings into concise, decision-oriented takeaways and commercial recommendations.

---

## Analytical Questions (Questions 1–5) & Execution Workflow

To ensure every analytical question was answered accurately and backed by verifiable figures, the project progressed systematically from relational data preparation in **Google BigQuery** to visual storytelling and executive synthesis in **Looker Studio**:

1. **Question 1 — Overall Sales Performance (`$1,754,750.57`):**
   - **What Was Answered:** Calculated total revenue across **3,339 orders** and **11,654 sold units** from **January 1, 2020 to December 31, 2021**, establishing the baseline top-line benchmark alongside supporting basket metrics (**$525.53** AOV and **3.49** average units per order).
   - **How We Got There:** Audited transaction records and date bounds in Google BigQuery, verified non-null keys and aggregation grain so orders were neither dropped nor double-counted, and surfaced the headline KPI on Page 1 of Looker Studio.

2. **Question 2 — Product Category Performance (Sales vs. Quantity):**
   - **What Was Answered:** Compared all seven product categories (`Robots`, `Drones`, `Robot Kits`, `Drone Kits`, `Training Videos`, `eBooks`, and `Blueprints`) across both revenue and unit volume, exposing the split between high-ticket hardware (`Robots` at **$743,505** and `Drones` at **$477,447**) and high-volume digital learning items (`eBooks` at **3,123** units, `Training Videos` at **2,081** units, and `Blueprints` at **1,618** units).
   - **How We Got There:** Joined order, product, and category tables in BigQuery, aggregated `SUM(total_sales)` and `SUM(order_qty)` by product category, and placed sorted horizontal bar charts side by side on Page 1 so revenue and volume contrasts stand out immediately.

3. **Question 3 — Regional City Performance (Sales vs. Quantity):**
   - **What Was Answered:** Identified top-performing cities across revenue and unit volume, showing `Washington` (**$55,382**; **308** units) and `Houston` (**$33,761**; **249** units) leading both dimensions while secondary markets split between volume-led cities (`Atlanta` with **153** units and `Chicago` with **152** units) and revenue-led cities (`Albany` at **$25,406** and `Miami` at **$24,833**).
   - **How We Got There:** Mapped customer location attributes to transaction records in BigQuery, ranked cities by total sales and total quantity, and built dedicated top-city horizontal bar charts on Page 1 with clean axis labels and value callouts.

4. **Question 4 — Top 5 Product Categories (Highest Sales & Highest Quantity):**
   - **What Was Answered:** Isolated the top five categories by revenue (`Robots`, `Drones`, `Robot Kits`, `Drone Kits`, and `Training Videos`) and by unit volume (`eBooks`, `Training Videos`, `Blueprints`, `Drone Kits`, and `Drones`), highlighting how hardware dominates dollar value while educational items dominate unit reach and overlap in `Drones` and `Drone Kits`.
   - **How We Got There:** Applied top-N ranking logic per metric in BigQuery and Looker Studio, validated that the top-ranked figures matched the full category breakdown, and arranged both Top 5 visuals cleanly on Page 1 before expanding time-series and mix exploration on Page 2.

5. **Question 5 — Commercial Recommendations to Maintain or Increase Sales:**
   - **What Was Answered:** Translated empirical findings from the detailed transaction table—including category concentration, the `2020` to `2021` `Robots` dip (**402,835** to **340,670**), digital-to-hardware conversion potential, city-level strengths, and monthly fluctuations (**~$53K–$96K** sales and **~380–590** units)—into actionable commercial strategies and expected business implications.
   - **How We Got There:** Cross-examined Page 1 rankings with Page 2 time-series trends, category mix shares, and year-over-year comparisons, then synthesized each insight into concrete actions tied to measurable commercial outcomes as detailed below.

---

## Key Results & Insights

- **Strong Revenue Base & Basket Economics:** PT Sejahtera Bersama generated **$1,754,750.57** across **3,339 orders** and **11,654 units**, achieving a **$525.53** AOV and **3.49** units per order.
- **High-Ticket Hardware vs. High-Volume Digital Mix:** `Robots` (**$743,505**; **42.4%** sales share) and `Drones` (**$477,447**; **27.2%** sales share) drive **69.6%** of total revenue, whereas `eBooks` (**3,123** units; **26.8%** unit share), `Training Videos` (**2,081** units; **17.9%**), and `Blueprints` (**1,618** units; **13.9%**) account for **58.6%** of total unit volume.
- **City-Level Concentration & Nuance:** `Washington` leads both sales (**$55,382**) and unit volume (**308** units), followed by `Houston` (**$33,761**; **249** units). Secondary markets show distinct profiles, with `Atlanta` (**153** units) and `Chicago` (**152** units) appearing in the top seven by quantity while `Albany` (**$25,406**) and `Miami` (**$24,833**) appear in the top seven by sales.
- **Monthly Volatility & 2020–2021 Category Shifts:** Monthly sales fluctuate roughly between **~$53K and ~$96K** and monthly unit volume between **~380 and ~590 units**, peaking around mid-2021. Year over year, `Drones` (**234,863** to **242,584**), `eBooks` (**28,876** to **30,093**), and `Training Videos` (**40,175** to **40,541**) rose, while `Robots` shifted from **402,835** to **340,670**.

---

## How This Project Supports Question 5: Commercial Recommendations

Question 5 asks what recommendations can be proposed to **maintain or increase sales** based on the detailed transaction table. This project provides the empirical baseline required to prioritize commercial actions with clear expected business implications:

- **Maintain Core Revenue (`Robots` & `Drones`):** Because `Robots` and `Drones` generate **69.6%** of revenue, protecting stock availability, fulfillment SLAs, and pricing discipline in these lines safeguards core cash flow and AOV (**$525.53**), while auditing the `2020` to `2021` dip in `Robots` (**402,835** to **340,670**) helps recover lost high-ticket demand.
- **Increase Revenue via Funnel & Basket Expansion:** Converting high-volume buyers of `eBooks`, `Training Videos`, and `Blueprints` (**58.6%** of unit volume) into `Robot Kits` (**$216,437**), `Drone Kits` (**$161,243**), and complete hardware units through targeted cross-selling and bundles creates a cost-efficient path to lift basket size above **3.49** units per order.
- **Execute Targeted City Playbooks:** Defending `Washington` and `Houston` preserves top-line stability, while pairing upsell campaigns in volume-strong cities (`Atlanta`, `Chicago`) with repeat-order initiatives in revenue-strong cities (`Albany`, `Miami`) improves regional commercial return.
- **Align Execution with Seasonality & Deeper Transaction Metrics:** Matching promotional calendars and stock buffers to monthly sales (**~$53K–$96K**) and unit (**~380–590**) cycles reduces waste, while extending transaction-level analysis into repeat purchase rates, discounting, and gross margin ensures future sales growth remains profitable.

---

## Business Implications

Acting on these findings shifts **PT Sejahtera Bersama** from descriptive reporting to disciplined commercial execution:

- **Revenue Stability & Risk Mitigation:** Concentrating operational safeguards around `Robots` and `Drones` (**69.6%** of total sales) protects the company's primary revenue engine and preserves the **$525.53** Average Order Value, while diagnosing the `2020` to `2021` drop in `Robots` (**402,835** to **340,670**) addresses a material year-over-year revenue headwind before it compounds.
- **Higher-Margin Growth Without Disproportionate Acquisition Cost:** Leveraging high-volume digital products (`eBooks`, `Training Videos`, and `Blueprints` at **58.6%** of total unit volume) as a cross-sell and bundling bridge into kits and hardware allows the business to lift basket size above **3.49** units per order using an existing, engaged buyer base.
- **Sharper Regional & Seasonal Resource Allocation:** Moving away from uniform regional campaigns toward tailored city playbooks—defending `Washington` and `Houston`, pushing hardware upsells in volume-led markets (`Atlanta` and `Chicago`), and driving repeat orders in revenue-led markets (`Albany` and `Miami`)—improves marketing efficiency and inventory turnover across monthly sales (**~$53K–$96K**) and unit (**~380–590**) cycles.
- **Foundation for Profitability Analytics:** Establishing clean BigQuery logic and structured two-page Looker Studio reporting creates a scalable foundation for next-phase analyses on repeat customer retention, promotional elasticity, and category-level gross margin.

---

## Closing Note

Thank you for exploring **Sales & Regional Category Growth Analytics — PT Sejahtera Bersama**, developed as part of the **Bank Muamalat Business Intelligence Analyst Project-Based Internship Program (BI Analyst Final Task)** using **Google BigQuery** and **Looker Studio**. This repository reflects a structured approach to data validation, analytical storytelling, and translating transaction metrics into practical business decisions.

Feel free to inspect the queries, dashboard structure, and insights shared here, and reach out if you would like to discuss data analytics, business intelligence workflows, or potential collaboration opportunities.
