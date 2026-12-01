# mart_deals:discount/revoke - Input: $v (deal id).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_deals:target/load
execute if score $ok mt.tmp matches 0 run return 0
data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.d int 1 run scoreboard players get $v mt.tmp
scoreboard players set $n mt.tmp 0
execute store result score $n mt.tmp run function mart_deals:discount/revoke_m with storage mart:tmp args
execute if score $n mt.tmp matches 0 run return run function mart:util/stale
function mart_deals:target/save
tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"Discount revoked.","color":"gray"}]
function mart_deals:discount/list
