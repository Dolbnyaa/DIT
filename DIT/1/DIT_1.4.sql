-- Задача 1.4 (Динамика прослушиваний по месяцам)
SELECT
    strftime('%Y-%m', listen_time) AS year_month,
    COUNT(*) AS total_listens
FROM listening_logs
GROUP BY year_month
ORDER BY year_month;