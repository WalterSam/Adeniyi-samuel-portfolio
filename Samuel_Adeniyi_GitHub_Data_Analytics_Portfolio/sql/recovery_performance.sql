-- Recovery Performance Analysis
-- Replace table/column names with the anonymized project schema.

SELECT
    recovery_officer,
    COUNT(*) AS recoveries_completed,
    SUM(target_recovery) AS target,
    SUM(recovery_amount) AS recovered_amount,
    ROUND(
        SUM(recovery_amount) / NULLIF(SUM(target_recovery), 0) * 100,
        2
    ) AS achievement_rate
FROM recovery_operations
GROUP BY recovery_officer
ORDER BY achievement_rate DESC;
