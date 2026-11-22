WITH
    maxscore AS (
        SELECT challenge_id, MAX(d.score) AS maxscores
        FROM challenges
            JOIN difficulty d USING (difficulty_level)
        GROUP BY
            challenge_id
    ),
    hitung AS (
        SELECT s.hacker_id, COUNT(DISTINCT s.challenge_id) AS jumlah_fullscore
        FROM submissions s
            JOIN maxscore m USING (challenge_id)
        WHERE
            s.score = m.maxscores
        GROUP BY
            s.hacker_id
        HAVING
            COUNT(DISTINCT s.challenge_id) > 1
    ),
    leaderboard AS (
        SELECT h.hacker_id, h.name, ht.jumlah_fullscore
        FROM hackers h
            JOIN hitung ht USING (hacker_id)
    )
SELECT hacker_id, name
FROM leaderboard
ORDER BY jumlah_fullscore DESC, hacker_id ASC;