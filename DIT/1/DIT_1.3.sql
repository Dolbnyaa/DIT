-- Задача 1.3 (Альбом с самой крутой коллаборацией)
WITH collab_songs AS (
    SELECT song_id, COUNT(*) AS n_artists
    FROM song_artists
    GROUP BY song_id
    HAVING COUNT(*) > 1
)
SELECT
    al.title AS album,
    ar.name  AS artist,
    COUNT(cs.song_id) AS collab_count
FROM albums al
JOIN artists ar       ON ar.artist_id = al.artist_id
JOIN songs s           ON s.album_id = al.album_id
JOIN collab_songs cs   ON cs.song_id = s.song_id
GROUP BY al.album_id, al.title, ar.name
ORDER BY collab_count DESC
LIMIT 1;