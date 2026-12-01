# mart_claim:buy/run
# -----------------------------------------------------------------------------
# Buys $num extra chunks for @s. Money first, then the allowance (all or
# nothing: if the payment fails nothing changes). At most 100 per purchase,
# so the total always stays far below the score limit.
# -----------------------------------------------------------------------------

execute unless score #on.bank mt.cfg matches 1 run return run function mart:util/disabled
execute unless score #cl.price mt.cfg matches 1.. run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Buying chunks is turned off on this server.","color":"red"}]
execute unless score $num mt.tmp matches 1..100 run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Buy between 1 and 100 chunks at a time.","color":"red"}]
scoreboard players operation $own mt.tmp = @s mt.id
function mart_claim:util/stats
scoreboard players operation $room mt.tmp = #cl.max mt.cfg
scoreboard players operation $room mt.tmp -= #cl.free mt.cfg
scoreboard players operation $room mt.tmp -= $b mt.tmp
execute if score $room mt.tmp matches ..0 run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"You already have the most land allowed.","color":"red"}]
execute if score $num mt.tmp > $room mt.tmp run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"You can only buy ","color":"red"},{"score":{"name":"$room","objective":"mt.tmp"},"color":"white"},{"text":" more.","color":"red"}]

scoreboard players operation $amt mt.tmp = $num mt.tmp
scoreboard players operation $amt mt.tmp *= #cl.price mt.cfg
scoreboard players operation $pid mt.tmp = @s mt.id
scoreboard players set $paid mt.tmp 0
execute store result score $paid mt.tmp run function mart_bank:api/debit
execute if score $paid mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"That costs ","color":"red"},{"score":{"name":"$amt","objective":"mt.tmp"},"color":"white"},{"text":" MB and you have ","color":"red"},{"score":{"name":"$bal","objective":"mt.tmp"},"color":"white"},{"text":" MB.","color":"red"}]
scoreboard players set $kind mt.tmp 11
scoreboard players operation $other mt.tmp = $num mt.tmp
function mart_bank:api/log

data modify storage mart:tmp cw set value {}
execute store result storage mart:tmp cw.o int 1 run scoreboard players get $own mt.tmp
function mart_claim:util/owner_init with storage mart:tmp cw
scoreboard players operation $b mt.tmp += $num mt.tmp
function mart_claim:util/set_bought with storage mart:tmp cw
function mart_claim:util/stats
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Bought ","color":"green"},{"score":{"name":"$num","objective":"mt.tmp"},"color":"white"},{"text":" chunk(s) for ","color":"green"},{"score":{"name":"$amt","objective":"mt.tmp"},"color":"white"},{"text":" MB. You may now claim ","color":"green"},{"score":{"name":"$al","objective":"mt.tmp"},"color":"white"},{"text":" chunks.","color":"green"}]
# More allowance for a team member may end the team's grace period.
data modify storage mart:tmp st set value {}
execute store result storage mart:tmp st.p int 1 run scoreboard players get @s mt.id
execute store result score $own mt.tmp run function mart_claim:team/area_team with storage mart:tmp st
function mart_claim:team/over_check
