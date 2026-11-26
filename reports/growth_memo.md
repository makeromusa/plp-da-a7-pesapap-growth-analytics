# PesaPap Growth Analytics Memo: Onboarding Experiment & KPI Review

**To:** Head of Growth, PesaPap  
**From:** Asman Makero Musa, Data Analyst  
**Subject:** Recommendation to Roll Out Simplified Onboarding Screen (Group B)

---

## Result
The A/B test across 3,000 users showed that the simplified sign-up screen (**Group B**) increased onboarding conversion from **10.46%** (151/1,443 in Control A) to **13.81%** (215/1,557 in Treatment B). This represents an absolute lift of **+3.34 percentage points** (**+31.96% relative lift**, 95% confidence interval: **1.01% to 5.67%**). A chi-square test confirms the difference is statistically significant ($\chi^2 = 7.51, p = 0.0061 < 0.05$), meaning the improvement is highly unlikely to be random noise. Group balance across counties ($p = 0.70$) and acquisition channels ($p = 0.58$) was well-randomized.

## Impact
At PesaPap's current acquisition run-rate (~750–1,000 new sign-ups per month) and an average spend of **KES 5,430** per active user across 4.08 transactions (ATV: KES 1,332), a +3.34 percentage-point conversion lift generates roughly **25–33 additional active transacting users per month**. This translates to approximately **KES 136,000 to KES 181,400 in incremental monthly transaction volume** (with a conservative lower-bound estimate of **KES 41,000–54,800/month** at the 1.01% CI floor). Furthermore, **Send Money** (KES 5.64M) and **Airtime** (KES 4.71M) drive 64.8% of total platform volume, while M1–M4 cohort retention holds strong at **52.6%–57.8%**.

## Recommendation
**Roll out the simplified onboarding screen (Group B) to 100% of new users.** Pair the launch with targeted marketing toward the **448 Champions** (averaging KES 10,040 spend) and automated win-back campaigns for the **761 At-Risk users** (averaging KES 2,114). During the first 30 days post-launch, monitor weekly conversion, fraud/KYC pass rates, and Month-1 cohort retention to confirm that the higher sign-up rate translates into durable transaction activity.

## Caveats
1. **Sample Ratio Mismatch (SRM):** Group sizes deviated slightly from 50/50 (1,443 A vs 1,557 B, $p = 0.0374$), warranting an engineering check on the randomization bucket assignment before future tests.
2. **Pre-Signup Timestamp Anomaly:** **3,737 of 12,000 transactions (31.14%)** carried dates prior to the user's `signup_date`, requiring engineering alignment between auth and ledger timestamps.
3. **Incomplete Final Month & Margin Costs:** June 2026 data ends on June 13 (causing an artificial `-57.6%` MoM drop), and transaction volume does not account for net take-rate margins, KYC verification costs, or customer support load.
