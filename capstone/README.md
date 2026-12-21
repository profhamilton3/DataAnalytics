# 📊 Capstone Project: Where Should an Economics Board Game Compete?
**Author:** Prof. Hamilton | **Course:** Data Analytics Foundation (CompTIA Data+) | **Status:** 🟡 In Progress (dashboard files and build guide ready; dashboard build next)

**Notebook:** [`board_games_dataset.ipynb`](board_games_dataset.ipynb) &nbsp;
<a href="https://colab.research.google.com/github/profhamilton3/DataAnalytics/blob/main/capstone/board_games_dataset.ipynb" target="_parent"><img src="https://colab.research.google.com/assets/colab-badge.svg" alt="Open In Colab"/></a>

## 📑 Table of Contents
1. [Project Overview & Business Problem](#1-project-overview--business-problem)
2. [Dataset Description & Governance](#2-dataset-description--governance)
3. [Key Business Questions](#3-key-business-questions)
4. [Capstone Progress Tracker](#4-capstone-progress-tracker)
5. [Tools & Technologies Used](#5-tools--technologies-used)
6. [Key Findings & Visuals](#6-key-findings--visuals)
7. [Executive Recommendations](#7-executive-recommendations)

## 1. Project Overview & Business Problem
A small publisher has to decide how to position **Black Wall Street MVP (BWSMVP)**, a 2–5 player economics and trading game that plays in 15–20 minutes. The options are family retail, the hobby market, or education and licensing. The decision-maker is the BWSMVP publisher. BWSMVP's own gameplay data covers only 10 pilot games, which is too few to judge the market on its own. This analysis therefore uses 20,343 ranked BoardGameGeek games to find which segment and design attributes go with higher ownership and ratings among comparable games, to guide where BWSMVP launches first.

## 2. Dataset Description & Governance
* **Source:** [Board Games Dataset (andrewmvd), Kaggle](https://www.kaggle.com/datasets/andrewmvd/board-games), scraped from BoardGameGeek. The file is `bgg_dataset.csv`, which uses semicolons as separators.
* **Dimensions:** 20,343 rows (one per ranked game) × 14 columns. It covers ranked games only, so unranked long-tail titles are excluded.
* **Cleaning & Privacy Notes:**
  * `Rating Average` and `Complexity Average` were stored as comma-decimal text (`8,79`) and are converted to numbers. A complexity of 0 (no weight votes) is treated as missing.
  * `Domains` is missing on 10,159 rows (50%). A chi-square test shows this missingness is tied to lower ratings (χ² = 689.4, p < 0.001), so those rows are **kept and labeled `Unlabeled`**, not dropped.
  * A complexity of 0 means no weight votes and is set to missing (426 rows).
  * `Mechanics` is split into 182 0/1 flags, one per mechanic. 1,598 rows have no mechanics listed.
  * Two comparable sets are defined from the mechanic flags:
    * `econ_trading` (1,558 games): uses Trading, Income, Loans, Market or Auction/Bidding.
    * `monopoly_style` (200 games): `econ_trading` plus Roll / Spin and Move. These are BWSMVP's closest design relatives. The rule catches 123 of the 143 roll-and-move "-opoly" titles; the misses are reskins tagged only with Roll / Spin and Move.
  * Zero values for `Play Time` (556), `Min Age` (1,251) and `Max Players` (161) mean "not provided" and are set to missing.
  * There are no duplicate rows or IDs. No rows are dropped.
  * The data holds game-level aggregates only, with no personal data.
  * The data dictionary is built in notebook Section 6.6 and saved as `bgg_data_dictionary.csv`.
* **BWSMVP telemetry:** this appears only as an appendix and proof of concept (pilot, n = 10 games). It is reported descriptively and never tested statistically.

## 3. Key Business Questions
1. **Group comparison:** How do ranked games that use economic and trading mechanics (`econ_trading`) compare with all other ranked games on Owned Users and Rating Average, split by Family and Strategy domain? A second comparison isolates Monopoly-style games (`monopoly_style`). *Decision: which shelf to aim for.*
2. **Relationship:** Within the comparable set, how does Complexity Average relate to ownership and rating, and where would BWSMVP's weight fall? *Decision: keep the rules light, or add depth.*
3. **Trend / driver:** Since 2000, has the number of economic and trading games published per year grown, and has their median rating risen or fallen as supply grew? *Decision: is this a crowded lane or an open one?*

## 4. Capstone Progress Tracker
- [x] **Session 101:** GitHub repository, README.md, and Google Colab set up
- [x] **Sessions 5 to 7:** Dataset chosen, business questions, cleaning and EDA notebook
- [x] **Session 8 checkpoint:** Cleaning and data dictionary (notebook Section 6, run on the full 20,343 rows)
- [x] **Sessions 9 to 10:** Hypothesis tests for Q1–Q3, with effect sizes, Holm correction and sensitivity checks (notebook Section 8)
- [x] **Session 13 (built early):** Inferring missing domains from mechanics, as a sensitivity check (notebook Section 7)
- [x] **Sessions 13 to 15:** Presentation charts for Q1–Q3 (notebook Section 9) and Q1 rerun with inferred domains (Section 8.2)
- [x] **Sessions 13 to 15:** Dashboard-ready files (notebook Section 10, [`data/`](data/)) and [Data Studio build guide](DATA_STUDIO_GUIDE.md)
- [ ] **Sessions 13 to 15:** BI dashboard link (Data Studio): *add the link here*
- [ ] **Before Session 17:** BWSMVP telemetry appendix (one game exported from the analytics dashboard)
- [ ] **Sessions 17 to 18:** Executive recommendations and final polish

## 5. Tools & Technologies Used
* **Python (Google Colab):** pandas, numpy, seaborn, matplotlib, scipy, scikit-learn
* **Other tools:** SQL, R / Posit Cloud, Data Studio (named Looker Studio until April 2026)
* **Version control:** GitHub ([@profhamilton3](https://github.com/profhamilton3))

## 6. Key Findings & Visuals

### Presentation charts (notebook Section 9)

![Chart 1: Economic games match their peers. Monopoly-style games don't.](images/charts/chart1_q1_group_comparison.png)

![Chart 2: Monopoly-style games rate about a point lower at every weight](images/charts/chart2_q2_rating_gap_by_weight.png)

![Chart 3: Among economic games, heavier games rate higher](images/charts/chart3_q2_bwsmvp_weight.png)

![Chart 4: The economic-games lane is getting less crowded](images/charts/chart4_q3_supply_trend.png)

### Statistical tests (notebook Section 8)
* **Q1: economic mechanics are neutral within a segment.** Across the whole catalog, economic games are owned somewhat more (median 455 owners against 302; Mann–Whitney *r* = 0.14, small) and rated the same. Within Family and within Strategy games, they match their peers on both measures, with every effect negligible.
* **Q1: the Monopoly-style format is the drag.** Compared with other economic games, Monopoly-style games are owned less (221 against 540, *r* = −0.30, medium) and rated much lower (5.22 against 6.61, *r* = −0.80, large). This is the biggest effect in the analysis.
* **Q1 holds up under three checks.** It survives removing the 840 auction-only games and using inferred domains. A small Family dip that appears with inferred domains disappears once Monopoly-style games are set aside.
* **Q2: heavier economic games rate higher.** Complexity has a moderate-to-strong link with rating (Spearman ρ = 0.57) and a weaker link with ownership (ρ = 0.25). The Monopoly-style rating gap holds at every complexity level: about 0.9 to 1.3 points lower than economic games of similar weight. So weight doesn't explain it.
* **BWSMVP's weight is 2.5** (95% CI 1.6–3.4; 10 votes from high school students at the CSUSB Academic Bowl, March 7, 2026). That is heavier than 90% of Monopoly-style games and near the middle of economic games. Economic games in its band (2.5–3.0) have a median of 742 owners and a median rating of 6.71.
* **Q3: the lane is open.** From 2000 to 2019, the number of economic games published each year rose (34 to 69; ρ = 0.92), but their share of new ranked games fell from 11–14% to about 6% (ρ = −0.87). Their ratings kept pace with the rest of the catalog (gap trend ρ = 0.12, p = 0.62).

### Earlier findings (Sections 5–7)
* **Missing domains are not random.** Of the games with a domain label, 59% are rated above the median. Of the games without one, only 41% are (χ² = 689.4, df = 1). Dropping the unlabeled rows would bias every comparison toward better-rated games.
* **Monopoly-style games are a headwind with hobbyist raters** (confirmed by the tests above). The 200 `monopoly_style` games have a median rating of 5.2, against 6.6 for economic games without roll-and-move. 56% of them sit in the bottom 10% of BGG rank, against 5%. Their median owned count is also lower: 221 against 540.
* **Domain labels are thin for this group.** Only 39 of the 200 Monopoly-style games have a domain label. 87% of those 39 are Family or Children's games. A classifier trained on labeled games (notebook Section 7) places 148 of the 161 unlabeled ones in Family. That agrees with the labeled games, but it is a model's inference, not a label.
* ***Monopoly* is the exception, not the rule.** It is rated 4.39 and ranked 20,337th of 20,343, yet it is the 64th most-owned game in the catalog (40,255 owners). Other Monopoly-style titles do not share that reach.
* **The well-rated exceptions add depth to the roll.** The highest-rated Monopoly-style games (*Colosseum* 7.22, *Merchant of Venus* 7.14, *The Island of El Dorado* 6.81) have complexity of about 1.8–2.8. That is heavier than the group's median of 1.7.
* **Limit:** BGG ownership counts hobbyists' collections, not retail or classroom sales. These data can't show whether families or schools buy Monopoly-style games. That question needs another source.
* **Missing domains can be partly inferred.** Mechanics plus basic traits predict the domain group with 75% accuracy, against a 60% baseline, and 91% when the model is confident. Family is the weakest group (F1 0.56). The model is confident on only 21% of unlabeled games, so these inferences are used only to check Q1, never to replace `Domains`.

## 7. Executive Recommendations
*(Add 3 data-backed actions in Sessions 17 to 18. The final recommendation will name BWSMVP's launch market and propose a classroom pilot as the next step for the education and licensing case.)*
