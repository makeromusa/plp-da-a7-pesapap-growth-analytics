# PesaPap Growth Analytics: SQL, KPIs & Onboarding Experiment

**Author:** Asman Makero Musa | **Course:** PLP Data Analytics — Week 5

## Project Summary
An end-to-end growth analytics review for **PesaPap**, a Kenyan digital-payments startup. The project builds a relational SQLite database (`pesapap.db`), audits and quantifies a pre-signup timestamp anomaly, answers core business questions using SQL (CTEs, `CASE WHEN`, `LAG`, `RANK`), establishes a KPI scorecard and metric dictionary, segments users via RFM and cohort retention, and evaluates an onboarding A/B test.

## Database Schema (Primary & Foreign Keys)
| Table | Rows | Primary Key | Foreign Key(s) | Description |
| :--- | :--- | :--- | :--- | :--- |
| `users` | 3,000 | `user_id` | — | User registration date, county, and acquisition channel |
| `transactions` | 12,000 | `txn_id` | `user_id` → `users(user_id)` | Transaction date, product (`Airtime`, `Bill Pay`, `Send Money`, `Merchant Pay`), and amount (KES) |
| `experiment` | 3,000 | `user_id` | `user_id` → `users(user_id)` | Onboarding A/B test assignment (`A` control vs `B` simplified screen) and conversion flag |

## Headline Recommendation
**Roll out the simplified onboarding screen (Group B) to 100% of new users.** Group B increased onboarding conversion from **10.46% to 13.81%** (+3.34 pp absolute lift / **+31.96% relative lift**, 95% CI `[1.01%, 5.67%]`, $\chi^2 = 7.51, p = 0.0061$), projected to add **25–33 active users/month** (~KES 136k–181k in monthly transaction volume per 1,000 sign-ups). Monitor SRM, KYC pass rates, and Month-1 retention post-launch. See [reports/growth_memo.md](reports/growth_memo.md) for full details.

## How to Run
```bash
pip install -r requirements.txt
python generate_data.py
jupyter notebook pesapap_analysis.ipynb
```
