WITH
    manhattan AS (
        select
            min(lat_n) AS min_lat,
            max(lat_n) as max_lat,
            min(long_w) AS min_long,
            max(long_w) as max_long
        from station
    )
select round(
        abs(max_lat - min_lat) + abs(max_long - min_long), 4
    )
from manhattan