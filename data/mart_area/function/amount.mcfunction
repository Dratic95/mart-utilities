# mart_area:amount - typed numbers for area prompts. Input: $await, $num.

execute if score $await mt.tmp matches 404 run return run function mart_area:manage/set_price
function mart:util/stale
