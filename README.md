# 📊 Account Status Distribution Analysis (SQL)

## 📌 Objective

This project analyzes the distribution of accounts by status, calculating both the number of accounts and their percentage relative to the total.

The goal is to monitor operational performance and identify potential bottlenecks in the approval process.

---

## 🛠 Tools & Technologies

* SQL (PostgreSQL)
* Data Analysis

---

## 📊 Business Problem

Understanding the distribution of accounts across different statuses is critical to evaluate operational efficiency.

This analysis answers:

* How many accounts are active, inactive, pending, or rejected?
* What percentage of the portfolio does each status represent?

---

## 🧮 SQL Analysis

```sql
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
```

---

## 📈 Metrics

* Number of accounts per status
* Percentage of accounts per status

---

## 🧠 Key Insights

* The distribution of accounts reveals operational bottlenecks
* High number of pending accounts may indicate delays in analysis
* Rejected accounts can highlight issues in approval criteria
* Active vs inactive ratio reflects portfolio health

---

## 🚀 Conclusion

This analysis provides a clear overview of the account lifecycle, helping businesses monitor performance and optimize their approval pipeline.

---

## 👨‍💻 Author

Manoel Sousa Gomes

🔗 LinkedIn: https://www.linkedin.com/in/manoel-sousa-712a6b240/
🔗 GitHub: https://github.com/Maelsousa
