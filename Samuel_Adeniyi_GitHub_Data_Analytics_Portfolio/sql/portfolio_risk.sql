-- Portfolio Risk Analysis
-- Example structure for an anonymized recovery portfolio.

SELECT
    risk_level,
    COUNT(*) AS accounts,
    SUM(outstanding_amount) AS outstanding_amount,
    AVG(days_past_due) AS avg_dpd
FROM recovery_portfolio
GROUP BY risk_level
ORDER BY outstanding_amount DESC;
