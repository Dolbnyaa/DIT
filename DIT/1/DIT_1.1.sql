-- Задача 1.1 (Самый прослушиваемый Rock-альбом)
SELECT
    al.title  AS album,
    ar.name   AS artist,
    SUM(cnt.listens) AS listens
FROM albums al
JOIN artists ar          ON ar.artist_id = al.artist_id
JOIN songs s              ON s.album_id = al.album_id
JOIN song_genres sg        ON sg.song_id = s.song_id
JOIN genres g               ON g.genre_id = sg.genre_id
JOIN (
    SELECT song_id, COUNT(*) AS listens
    FROM listening_logs
    GROUP BY song_id
) cnt ON cnt.song_id = s.song_id
WHERE g.name = 'Rock'
GROUP BY al.album_id, al.title, ar.name
ORDER BY listens DESC
LIMIT 1;