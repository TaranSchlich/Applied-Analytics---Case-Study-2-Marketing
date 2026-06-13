# Mini-Project 2 — Clustering + LLM Review Analysis

Second-phase work for Case Study 2. Two stakeholder requests from Natalie (lead marketing strategist):

1. **A data-driven way to segment customers** into four tiers based on age and total spend — so marketing can allocate budget intelligently (premium tactics like physical mail for top spenders, lighter touches for everyone else).
2. **Use AI to read customer reviews** — translate, score sentiment, and surface themes from multilingual feedback.

## Workflow

| Step | Folder | Tooling |
|---|---|---|
| 1. K-Means clustering on age + spend | [`clustering/`](./clustering) | Snowflake notebooks · Python · scikit-learn |
| 2. AI review analysis pilot | [`llm-review-analysis/`](./llm-review-analysis) | Databricks · `ai_translate`, `ai_analyze_sentiment`, `ai_summarize` |
| 3. Stakeholder presentation + video | [`deliverables/`](./deliverables) | PowerPoint · Loom |

## Files

### Clustering

| Path | Description |
|---|---|
| [`clustering/clustering-analysis.ipynb`](./clustering/clustering-analysis.ipynb) | Main analysis — pulls customer features from Snowflake, scales them, fits K-Means with k=4, and renders all five required visualizations |
| [`clustering/lab-notebook.ipynb`](./clustering/lab-notebook.ipynb) | Course follow-along on a sample dataset |

### LLM Review Analysis

| Path | Description |
|---|---|
| [`llm-review-analysis/review-analysis.ipynb`](./llm-review-analysis/review-analysis.ipynb) | Translates Korean/Spanish reviews to English, classifies sentiment, summarizes non-positive reviews |
| [`llm-review-analysis/lab-notebook.ipynb`](./llm-review-analysis/lab-notebook.ipynb) | Course follow-along exploring AI functions |
| [`llm-review-analysis/results/all-reviews-with-sentiment.csv`](./llm-review-analysis/results/all-reviews-with-sentiment.csv) | All 47 reviews — original, English translation, sentiment label |
| [`llm-review-analysis/results/non-positive-review-summaries.csv`](./llm-review-analysis/results/non-positive-review-summaries.csv) | 16 mixed/negative reviews + ≤5-word AI-generated summaries |

### Deliverables

| Path | Description |
|---|---|
| [`deliverables/Mini-Project-2-Presentation.pptx`](./deliverables/Mini-Project-2-Presentation.pptx) | 5-slide stakeholder deck (cover + 4 content) |
| [`deliverables/VIDEO.md`](./deliverables/VIDEO.md) | Link to the Loom walkthrough |

## Headline Results

### Clustering — four tiers

| Tier | Cluster | Customers | Median Spend | Recommended Channel |
|---|---|---|---|---|
| **VIPs** | 1 | ~3,500 (5%) | $450 (top: $1,920) | Physical mail · exclusive previews |
| **Mid-Tier (Growth Target)** | 3 | ~9,800 (15%) | $220 | Personalized email + offers |
| **Older Light Buyers** | 0 | ~28,500 (43%) | $50 | Email + holiday postcards |
| **Younger Light Buyers** | 2 | ~25,000 (37%) | $50 | TikTok · Instagram |

### LLM Pilot — 47 reviews, 2 languages

- **66% Positive** (31 reviews) · **34% Mixed** (16 reviews) · **0% Negative**
- **Top fix-it themes**: color mismatch with photos, zipper sticks/breaks, sizing inconsistency, feature requests (hood, more pockets)
- **Top positive language**: *"warm,"* *"comfortable,"* *"durable,"* *"worth the price"*

## Why This Approach

- **Unsupervised ML over rules** — Natalie wanted segmentation discovered from the data, not imposed by a marketer's gut
- **k=4** — explicit stakeholder constraint (more than four becomes operationally hard for campaign planning)
- **Features** — age + total spend, per the brief; deliberately *no* gender to avoid duplicating the demographic analysis from Phase 1
- **Plain-language deliverables** — leadership is non-technical, so the presentation contains no code, no formulas, no Databricks UI
