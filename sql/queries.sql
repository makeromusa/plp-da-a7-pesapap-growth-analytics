-- ============================================================================
-- PesaPap Growth Analytics: SQL Validation & Business Queries (SQLite)
-- ============================================================================

-- Validation Query: How many transactions occur before the user's signup_date,
-- and what share of total transactions and revenue do they represent?
SELECT
    COUNT(*) AS total_txns,
    SUM(CASE WHEN t.txn_date < u.signup_date THEN 1 ELSE 0 END) AS pre_signup_txns,
    ROUND(100.0 * SUM(CASE WHEN t.txn_date < u.signup_date THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_pre_signup,
    SUM(CASE WHEN t.txn_date < u.signup_date THEN t.amount ELSE 0 END) AS pre_signup_value
FROM transactions t
JOIN users u ON t.user_id = u.user_id;

-- Question a: What are PesaPap's core platform KPIs (valid post-signup transactions,
-- active users, total transaction value, and average transaction value)?
SELECT
    COUNT(*) AS valid_txns,
    COUNT(DISTINCT t.user_id) AS active_users,
    SUM(t.amount) AS total_value_kes,
    ROUND(AVG(t.amount), 2) AS avg_txn_value_kes
FROM transactions t
JOIN users u ON t.user_id = u.user_id
WHERE t.txn_date >= u.signup_date;

-- Question b: Which product generates the highest transaction value, count, and AOV?
SELECT
    t.product,
    COUNT(*) AS txn_count,
    SUM(t.amount) AS total_value_kes,
    ROUND(AVG(t.amount), 2) AS avg_txn_value_kes
FROM transactions t
GROUP BY t.product
ORDER BY total_value_kes DESC;

-- Question c: How do counties compare on active users, transactions, and total value?
SELECT
    u.county,
    COUNT(DISTINCT t.user_id) AS active_users,
    COUNT(t.txn_id) AS txn_count,
    SUM(t.amount) AS total_value_kes,
    ROUND(1.0 * SUM(t.amount) / COUNT(DISTINCT t.user_id), 2) AS avg_spend_per_user
FROM users u
JOIN transactions t ON u.user_id = t.user_id
GROUP BY u.county
ORDER BY total_value_kes DESC;

-- Question d: Which acquisition channel drives the most registered users and total revenue?
SELECT
    u.acquisition_channel,
    COUNT(DISTINCT u.user_id) AS registered_users,
    COUNT(DISTINCT t.user_id) AS active_users,
    COALESCE(SUM(t.amount), 0) AS total_value_kes
FROM users u
LEFT JOIN transactions t ON u.user_id = t.user_id
GROUP BY u.acquisition_channel
ORDER BY total_value_kes DESC;

-- Question e: How many registered users have zero transactions (inactive users)?
SELECT
    COUNT(*) AS inactive_users
FROM users u
LEFT JOIN transactions t ON u.user_id = t.user_id
WHERE t.txn_id IS NULL;

-- Question f: Who are the top 10 highest-spending users ranked by total transaction value?
SELECT
    t.user_id,
    u.county,
    u.acquisition_channel,
    COUNT(t.txn_id) AS txn_count,
    SUM(t.amount) AS total_spend_kes,
    RANK() OVER (ORDER BY SUM(t.amount) DESC) AS spend_rank
FROM transactions t
JOIN users u ON t.user_id = u.user_id
GROUP BY t.user_id, u.county, u.acquisition_channel
ORDER BY spend_rank
LIMIT 10;

-- Question g (CTE + CASE WHEN): How are transactions distributed across value tiers
-- (Small < 500, Medium 500-1999, Large >= 2000) and what share of revenue does each contribute?
WITH tiered_txns AS (
    SELECT
        txn_id,
        amount,
        CASE
            WHEN amount >= 2000 THEN 'Large (>= 2000)'
            WHEN amount >= 500 THEN 'Medium (500-1999)'
            ELSE 'Small (< 500)'
        END AS value_tier
    FROM transactions
)
SELECT
    value_tier,
    COUNT(*) AS txn_count,
    SUM(amount) AS total_value_kes,
    ROUND(100.0 * SUM(amount) / (SELECT SUM(amount) FROM tiered_txns), 1) AS revenue_share_pct
FROM tiered_txns
GROUP BY value_tier
ORDER BY total_value_kes DESC;

-- Question h (CTE + LAG): What is the monthly transaction volume, revenue,
-- and month-over-month (MoM) growth percentage? (Note: 2026-06 is partial through June 13)
WITH monthly_rev AS (
    SELECT
        strftime('%Y-%m', txn_date) AS txn_month,
        COUNT(*) AS txn_count,
        COUNT(DISTINCT user_id) AS active_users,
        SUM(amount) AS revenue_kes
    FROM transactions
    GROUP BY txn_month
)
SELECT
    txn_month,
    txn_count,
    active_users,
    revenue_kes,
    LAG(revenue_kes) OVER (ORDER BY txn_month) AS prev_month_kes,
    ROUND(100.0 * (revenue_kes - LAG(revenue_kes) OVER (ORDER BY txn_month))
          / LAG(revenue_kes) OVER (ORDER BY txn_month), 1) AS mom_growth_pct
FROM monthly_rev
ORDER BY txn_month;
