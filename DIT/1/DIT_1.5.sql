-- Задача 1.5 (Популярность жанров по регионам)
SELECT
    g.name    AS genre,
    ll.region AS region,
    COUNT(*)  AS total_listens
FROM listening_logs ll
JOIN song_genres sg ON sg.song_id = ll.song_id
JOIN genres g        ON g.genre_id = sg.genre_id
GROUP BY g.name, ll.region
ORDER BY genre, total_listens DESC;