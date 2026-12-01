# mart_claim:admin/grant
# -----------------------------------------------------------------------------
# OP: /function mart_claim:admin/grant {player:"Steve",chunks:5}
# Adds bought chunks without payment (negative numbers take them away; never
# below 0). Works for offline players.
# -----------------------------------------------------------------------------

$data modify storage mart:tmp adm set value {player:"$(player)"}
$scoreboard players set $num mt.tmp $(chunks)
function mart_bank:admin/lookup with storage mart:tmp adm
execute unless score $pid mt.tmp matches 1.. run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"No registered player has that name.","color":"red"}]
scoreboard players operation $own mt.tmp = $pid mt.tmp
function mart_claim:util/stats
data modify storage mart:tmp cw set value {}
execute store result storage mart:tmp cw.o int 1 run scoreboard players get $own mt.tmp
function mart_claim:util/owner_init with storage mart:tmp cw
scoreboard players operation $b mt.tmp += $num mt.tmp
execute if score $b mt.tmp matches ..-1 run scoreboard players set $b mt.tmp 0
function mart_claim:util/set_bought with storage mart:tmp cw
function mart_claim:util/stats
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"They now have ","color":"green"},{"score":{"name":"$b","objective":"mt.tmp"},"color":"white"},{"text":" bought chunks and may claim ","color":"green"},{"score":{"name":"$al","objective":"mt.tmp"},"color":"white"},{"text":" in all.","color":"green"}]
# A member's allowance is part of the team pool: check the team (grace period).
data modify storage mart:tmp st set value {}
execute store result storage mart:tmp st.p int 1 run scoreboard players get $pid mt.tmp
execute store result score $own mt.tmp run function mart_claim:team/area_team with storage mart:tmp st
function mart_claim:team/over_check
