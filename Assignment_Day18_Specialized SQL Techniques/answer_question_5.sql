WITH
    maxscore AS (
        select
            challenge_id,
            hacker_id,
            MAX(score) AS max_score
        from submissions
        group by
            hacker_id,
            challenge_id
    ),
    nama AS (
        select h.hacker_id, h.name, m.max_score
        from hackers h
            join maxscore m on h.hacker_id = m.hacker_id
    )
select hacker_id, name, sum(max_score) AS score
from nama
group by
    hacker_id,
    name
having
    sum(max_score) > 0
order by 3 DESC, 1 ASC