# mart_deals:discount/save
# -----------------------------------------------------------------------------
# Final step: stores the discount on the shop/area, replacing any earlier one
# for the same player and scope, and tells the player if they're online.
# Input: $v (duration 1 = 1 h, 2 = 1 day, 3 = 7 days, 4 = forever).
# -----------------------------------------------------------------------------

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_deals:target/load
execute if score $ok mt.tmp matches 0 run return 0
execute unless score $v mt.tmp matches 1..4 run return run function mart:util/stale
execute unless score @s mt.w_p matches 1.. run return run function mart:util/stale
execute unless score @s mt.w_v matches 1..100 run return run function mart:util/stale
execute unless score @s mt.w_scope matches 0.. run return run function mart:util/stale
execute if score @s mt.w_kind matches 2 run scoreboard players set @s mt.w_scope 0

data modify storage mart:tmp nd set value {type:1,until:0}
execute store result storage mart:tmp nd.p int 1 run scoreboard players get @s mt.w_p
execute store result storage mart:tmp nd.scope int 1 run scoreboard players get @s mt.w_scope
execute store result storage mart:tmp nd.v int 1 run scoreboard players get @s mt.w_v
execute if score @s mt.w_v matches 100 run data modify storage mart:tmp nd.type set value 2
scoreboard players operation $until mt.tmp = #now mt.tmp
execute if score $v mt.tmp matches 1 run scoreboard players add $until mt.tmp 72000
execute if score $v mt.tmp matches 2 run scoreboard players add $until mt.tmp 1728000
execute if score $v mt.tmp matches 3 run scoreboard players add $until mt.tmp 12096000
execute if score $v mt.tmp matches 1..3 store result storage mart:tmp nd.until int 1 run scoreboard players get $until mt.tmp
execute store result score $d mt.tmp run data get storage mart:tmp tg.next_deal
execute if score $d mt.tmp matches ..0 run scoreboard players set $d mt.tmp 1
execute store result storage mart:tmp nd.d int 1 run scoreboard players get $d mt.tmp
execute store result storage mart:tmp tg.next_deal int 1 run scoreboard players add $d mt.tmp 1

# Drop expired entries and any older deal for the same player + scope.
function mart_deals:discount/prune
function mart_deals:discount/replace with storage mart:tmp nd
data modify storage mart:tmp tg.deals append from storage mart:tmp nd
function mart_deals:target/save

tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"Discount saved.","color":"green"}]
tag @s add mt.giver
data modify storage mart:tmp nd.tid set from storage mart:tmp tg.id
execute if score @s mt.w_kind matches 1 as @a if score @s mt.id = @a[tag=mt.giver,limit=1] mt.w_p run function mart_deals:discount/notify_shop with storage mart:tmp nd
execute if score @s mt.w_kind matches 2 as @a if score @s mt.id = @a[tag=mt.giver,limit=1] mt.w_p run function mart_deals:discount/notify_area with storage mart:tmp nd
tag @s remove mt.giver
scoreboard players reset @s mt.w_p
scoreboard players reset @s mt.w_v
scoreboard players reset @s mt.w_scope
function mart_deals:discount/list
