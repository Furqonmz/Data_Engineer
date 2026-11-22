WITH
    StudentGrades AS (
        SELECT s.id, s.name, s.marks, g.grade
        from students s
            join grades g ON s.marks BETWEEN g.min_mark AND g.max_mark
    )
SELECT
    CASE
        when grade < 8 then null
        else name
    end as name,
    grade,
    marks
from StudentGrades
order by
    2 desc,
    case
        when grade >= 8 then name
    end asc,
    case
        when grade < 8 then marks
    end asc