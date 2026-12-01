# mart_deals:target/load
# -----------------------------------------------------------------------------
# Loads the shop or area that @s's deal wizard points at (mt.w_kind/mt.w_id)
# into mart:tmp tg and checks @s may manage it. Returns 1 on success,
# otherwise prints why and returns 0.
# -----------------------------------------------------------------------------

data remove storage mart:tmp tg
execute unless score @s mt.w_kind matches 1..2 run return run function mart_shop:util/stale0
execute if score @s mt.w_kind matches 1 unless score #on.shop mt.cfg matches 1 run return run function mart_deals:target/off
execute if score @s mt.w_kind matches 2 unless score #on.area mt.cfg matches 1 run return run function mart_deals:target/off
data modify storage mart:tmp ta set value {}
execute store result storage mart:tmp ta.id int 1 run scoreboard players get @s mt.w_id
execute if score @s mt.w_kind matches 1 run function mart_deals:target/load_shop with storage mart:tmp ta
execute if score @s mt.w_kind matches 2 run function mart_deals:target/load_area with storage mart:tmp ta
execute unless data storage mart:tmp tg.id run return run function mart_shop:util/stale0

execute store result score $tgo mt.tmp run data get storage mart:tmp tg.owner
execute if score $tgo mt.tmp = @s mt.id unless data storage mart:tmp tg{admin:1b} run return 1
execute if score @s mt.w_kind matches 1 if data storage mart:tmp tg{admin:1b} if entity @s[tag=mt.admin] run return 1
return run function mart_shop:util/denied0
