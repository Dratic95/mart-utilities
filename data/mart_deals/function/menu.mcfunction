# mart_deals:menu
# Deals menu for a shop ($v = 1, uses mt.ctx_shop) or an area ($v = 2,
# uses mt.ctx_area). Context: as the owner.

execute unless score $v mt.tmp matches 1..2 run return run function mart:util/stale
scoreboard players operation @s mt.w_kind = $v mt.tmp
execute if score $v mt.tmp matches 1 run scoreboard players operation @s mt.w_id = @s mt.ctx_shop
execute if score $v mt.tmp matches 2 run scoreboard players operation @s mt.w_id = @s mt.ctx_area
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_deals:target/load
execute if score $ok mt.tmp matches 0 run return 0

data modify storage mart:tmp dm set value {}
data modify storage mart:tmp dm.id set from storage mart:tmp tg.id
execute store result storage mart:tmp dm.n int 1 run data get storage mart:tmp tg.deals
execute store result score $c mt.tmp run data get storage mart:tmp tg.id
execute if score @s mt.w_kind matches 1 run scoreboard players add $c mt.tmp 20200000
execute if score @s mt.w_kind matches 2 run scoreboard players add $c mt.tmp 40300000
execute store result storage mart:tmp dm.back int 1 run scoreboard players get $c mt.tmp
execute if score @s mt.w_kind matches 1 run data modify storage mart:tmp dm.what set value "shop"
execute if score @s mt.w_kind matches 2 run data modify storage mart:tmp dm.what set value "area"
function mart_deals:menu_show with storage mart:tmp dm
