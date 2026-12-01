# Input: $aid = period. Stops selling that pass length.

scoreboard players operation $period mt.tmp = $aid mt.tmp
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:manage/load_owned
execute if score $ok mt.tmp matches 0 run return 0
execute unless score $period mt.tmp matches 1..3 run return run function mart:util/stale
scoreboard players set $num mt.tmp 0
function mart_area:manage/write_price
