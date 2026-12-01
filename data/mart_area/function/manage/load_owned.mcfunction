# Loads @s's current area (mt.ctx_area) and checks @s owns it and it is
# active. Returns 1 or prints why and returns 0.

scoreboard players operation $aid mt.tmp = @s mt.ctx_area
execute unless score $aid mt.tmp matches 1.. run return run function mart_shop:util/stale0
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:util/load
execute if score $ok mt.tmp matches 0 run return run function mart_shop:util/stale0
execute unless data storage mart:tmp ar{status:1} run return run function mart_shop:util/stale0
execute unless function mart_area:util/is_owner run return run function mart_shop:util/denied0
return 1
