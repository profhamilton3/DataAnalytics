# Data Studio Dashboard: Build Guide

This guide builds the capstone dashboard in [Data Studio](https://datastudio.google.com/), which was called Looker Studio until April 2026. The dashboard lets an audience explore the findings themselves. The statistical tests stay in the notebook (Section 8).

> Data Studio was redesigned in 2026, so a few menu names may differ slightly from the wording below. The steps and settings are the same.

## What you need

Two CSV files, made by notebook **Section 10**. Copies are also in [`capstone/data/`](data/):

| File | Rows | What it holds |
|---|---|---|
| `bgg_dashboard.csv` | 20,343 (one per game) | 24 columns: rank, rating, ownership, weight, weight band, segment, and the comparison groups |
| `bgg_dashboard_yearly.csv` | 20 (2000–2019) | Yearly counts, economic games' share of releases, and median ratings |

## The dashboard at a glance

| Page | Charts | Question |
|---|---|---|
| 1. Overview | 3 scorecards, a BWSMVP text box and 2 filter controls | Framing |
| 2. Compare groups | Median rating and ownership by group and by segment | Q1 |
| 3. Weight | Median rating by weight band; complexity against rating scatter | Q2 |
| 4. Market trend | Economic games' share by year; median ratings by year | Q3 |
| 5. Game explorer | A searchable table of every game, linked to BGG | Q&A |

Colors: use **orange** for Monopoly-style games, **blue** for other economic games and **gray** for other games, the same as the notebook charts.

---

## Step 1: Create the two data sources

1. Go to https://datastudio.google.com/ and sign in.
2. Click **Create → Data source**, then choose the **CSV file upload** connector.
3. Upload `bgg_dashboard.csv` and click **Connect**.
4. In the field list, check and fix these field types:

   | Field | Set type to | Default aggregation |
   |---|---|---|
   | `game_id`, `year_published`, `bgg_rank` | Number | **None** (these are labels, not quantities to add) |
   | `bgg_url` | URL | None |
   | `rating_average`, `complexity_average`, `owned_users`, `users_rated` | Number | Average (each chart switches it to **Median**) |
   | `econ_trading`, `monopoly_style`, `roll_and_move`, `domains_missing` | Number | Sum (summing these 0/1 flags counts the games) |
   | All other text fields | Text | None |

5. Make sure **Field Editing in Reports** is turned on. It's on by default for new data sources, and you need it to pick Median in each chart.
6. Rename the data source **BWSMVP capstone: games**.
7. Repeat steps 2–6 for `bgg_dashboard_yearly.csv`. Set `year` to Number with aggregation **None**, and name it **BWSMVP capstone: yearly**.

## Step 2: Create the report

1. Click **Create → Report**, then add the **BWSMVP capstone: games** data source.
2. Rename the report **Where Should an Economics Board Game Compete?**
3. Add pages until there are five, and name them as in the table above.
4. Optional: in **Theme and layout**, pick a light theme. The default one is fine.

> **Use Median every time you add rating or ownership to a chart.** In the chart's **Setup** panel, click the field's aggregation label and choose **Median**. Ownership is heavily skewed, and averages won't match the notebook.

## Step 3: Page 1, Overview

1. **Scorecard: games.** Metric: **Record Count**. Label: "Ranked games".
2. **Scorecard: economic games.** Metric: `econ_trading` (Sum). Label: "Economic games".
3. **Scorecard: Monopoly-style games.** Metric: `monopoly_style` (Sum). Label: "Monopoly-style games".
4. **Text box:** "BWSMVP weight: 2.5 (95% CI 1.6–3.4). 10 playtester votes, Academic Bowl at CSUSB, March 7, 2026."
5. **Drop-down list control** on `segment`, and another on `comparison_group`. Right-click each and choose **Make report-level**, so they filter every page.

**Check:** with no filters, the scorecards read **20,343**, **1,558** and **200**.

## Step 4: Page 2, Compare groups (Q1)

1. **Bar chart: rating by group.**
   - Dimension: `comparison_group`.
   - Metric: `rating_average` set to **Median**.
   - Sort by the metric, descending.
2. **Bar chart: ownership by group.** The same chart with `owned_users` set to **Median**.
3. **Column chart: economic games within each segment.**
   - Dimension: `segment`. Breakdown dimension: `econ_group`.
   - Metric: `rating_average` set to **Median**.
   - Add a chart filter: **Include** `segment` **In** Family, Strategy.
4. Duplicate chart 3 and switch the metric to `owned_users` (**Median**).

**Check:**

| Group | Median rating | Median owned |
|---|---|---|
| Monopoly-style | 5.22 | 221 |
| Other economic | 6.61 | 540 |
| Other games | 6.43 | 302 |
| Family: Economic / Not economic | 6.41 / 6.43 | 1,438 / 1,433 |
| Strategy: Economic / Not economic | 7.01 / 7.03 | 1,844 / 1,703 |

*Takeaway: within a segment, economic games match their peers, and Monopoly-style games trail other economic games.*

## Step 5: Page 3, Weight (Q2)

1. **Line chart: rating by weight band.**
   - Dimension: `weight_band`. Breakdown dimension: `comparison_group`.
   - Metric: `rating_average` set to **Median**.
   - Sort by `weight_band`, ascending.
   - Chart filters: **Include** `econ_trading` **Equal to** 1, and **Exclude** `weight_band` **Equal to** Unknown.
   - Set the series colors to orange (Monopoly-style) and blue (Other economic).
2. **Scatter chart: complexity against rating, economic games.**
   - Dimension: `name`. Metrics: `complexity_average` (X) and `rating_average` (Y).
   - Chart filter: **Include** `econ_trading` **Equal to** 1.
   - In **Style**, add a reference line at **2.5** on the X axis, labeled "BWSMVP".
   - If fewer points appear than expected, raise the point limit in **Setup**. There are 1,558 economic games, and 1,533 of them have a weight.

**Check:** median ratings by band.

| Band | 1.0–1.5 | 1.5–2.0 | 2.0–2.5 | 2.5–3.0 | 3.0–3.5 | 3.5–5.0 |
|---|---|---|---|---|---|---|
| Other economic | 6.10 | 6.26 | 6.56 | 6.71 | 7.07 | 7.53 |
| Monopoly-style | 5.20 | 5.20 | 5.30 | 5.74 (7 games) | 5.29 (3 games) | none |

*Takeaway: heavier economic games rate higher, and the Monopoly-style gap holds at every weight.*

## Step 6: Page 4, Market trend (Q3)

On this page, switch each chart's data source to **BWSMVP capstone: yearly**. The report-level filters don't apply to this source.

1. **Line chart: share of releases.**
   - Dimension: `year`. Metric: `econ_share_pct` (Sum: one row per year, so Sum shows the value itself).
   - Sort by `year`, ascending.
   - Axis title: "Economic games, % of new ranked games".
2. **Line chart: median rating by year.**
   - Dimension: `year`. Metrics: `econ_median_rating` and `other_median_rating`.
   - Sort by `year`, ascending.
3. **Text box:** "2020 onward is left out. The data were collected in early 2021, and newer games had too few ratings to be ranked."

**Check:** the share starts at **11.5%** in 2000 and ends at **6.1%** in 2019.

*Takeaway: more economic games each year, a shrinking share of releases, and ratings that keep pace.*

## Step 7: Page 5, Game explorer

1. Add a **calculated field** named `game_link` with the formula `HYPERLINK(bgg_url, name)`.
2. **Table** with these dimensions: `game_link`, `year_published`, `bgg_rank`, `rating_average`, `complexity_average`, `owned_users`, `comparison_group`, `segment`. Set aggregation to **None**, so each row is one game.
   - Sort by `bgg_rank`, ascending. Rows per page: 25.
3. **Input box control** on `name`, so viewers can type "Monopoly" or "Catan".

**Check:** searching "Catan" shows rank 395, rating 7.15, weight 2.32, Other economic. Searching "Monopoly" shows the base game at rank 20,337, rating 4.39, weight 1.65, Monopoly-style.

## Step 8: Share and record the link

1. Click **Share → Manage access**, and set link sharing to **Anyone with the link can view**.
2. Copy the report link into the README progress tracker, under "BI dashboard link".
3. Optional: **File → Embed report** gives code for Google Sites or a course page.

## If something goes wrong

| Problem | Fix |
|---|---|
| Upload fails with a header error | Headers may use only letters, numbers and underscores. Rerun notebook cell 10.3, which checks this. |
| A number looks like a total | Its aggregation is Sum or Average. Switch it to Median in the chart's Setup panel. |
| Years show as 2,019 | Set `year_published` or `year` to aggregation None, and turn off thousands separators in the field format. |
| Weight bands are out of order | Sort by `weight_band` ascending. The labels are built to sort correctly as text. |
| Rank tiers are out of order | The `rank_tier` labels start with 1–6 so they sort in rank order. Sort ascending. |
