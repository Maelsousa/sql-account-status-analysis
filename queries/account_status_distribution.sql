-- 📊 Account Status Distribution Analysis
-- Objective: Analyze the distribution of accounts by status and calculate their percentage

WITH account_status AS (
    SELECT 
        CASE 
            WHEN tc.fl_status_conta = 'A' THEN 'Active'
            WHEN tc.fl_status_conta = 'I' THEN 'Inactive'
        END AS status
    FROM decisionscard.t_cliente tc

    UNION ALL

    SELECT 
        CASE 
            WHEN tc.fl_status_analise = 'P' THEN 'Pending Analysis'
            WHEN tc.fl_status_analise = 'R' THEN 'Rejected'
        END AS status
    FROM decisionscard.t_cliente tc
),

fixed_status AS (
    SELECT 'Active' AS status
    UNION ALL 
    SELECT 'Inactive'
    UNION ALL 
    SELECT 'Pending Analysis'
    UNION ALL 
    SELECT 'Rejected'
)

SELECT 
    fs.status,
    COUNT(asd.status) AS quantity,
    ROUND(
        (COUNT(asd.status)::NUMERIC / SUM(COUNT(asd.status)) OVER()) * 100,
        2
    ) AS percentage
FROM fixed_status fs
LEFT JOIN account_status asd 
    ON fs.status = asd.status
GROUP BY fs.status
ORDER BY quantity DESC;
