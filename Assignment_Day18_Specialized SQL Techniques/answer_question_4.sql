WITH property as (
    select
        w.id,
        wp.age,
        w.coins_needed,
        w.power,
        wp.is_evil
    from wands w
    join wands_property wp using(code)
    where wp.is_evil = 0
), harga_minimum AS (
    select
        *,
        min(coins_needed) over(partition by age, power) as min_coins
    from property
)


select
    id,
    age,
    coins_needed,
    power
from harga_minimum
where coins_needed = min_coins
order by power desc, age desc
