--Задача 1.2 (Кто в топ-20% по хитам)
WITH song_listens AS (
    SELECT song_id, COUNT(*) AS listens
    FROM listening_logs
    GROUP BY song_id
),
ranked AS (
    SELECT
        song_id,
        listens,
        NTILE(5) OVER (ORDER BY listens DESC) AS quintile
    FROM song_listens
),
top20 AS (
    SELECT song_id FROM ranked WHERE quintile = 1
)
SELECT
    ar.name AS artist,
    COUNT(DISTINCT sa.song_id) AS top_songs
FROM top20 t
JOIN song_artists sa ON sa.song_id = t.song_id
JOIN artists ar       ON ar.artist_id = sa.artist_id
GROUP BY ar.artist_id, ar.name
ORDER BY top_songs DESC
LIMIT 1;