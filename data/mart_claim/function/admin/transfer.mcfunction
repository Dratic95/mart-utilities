# mart_claim:admin/transfer
# -----------------------------------------------------------------------------
# OP: /function mart_claim:admin/transfer {from:"Steve",to:"Alex"}
# Moves all of one player's land to another (allowance is not checked). Each
# chunk keeps its visitor rules. Trust lists are not moved.
# -----------------------------------------------------------------------------

$data modify storage mart:tmp adm set value {player:"$(from)"}
function mart_bank:admin/lookup with storage mart:tmp adm
scoreboard players operation $from mt.tmp = $pid mt.tmp
$data modify storage mart:tmp adm set value {player:"$(to)"}
function mart_bank:admin/lookup with storage mart:tmp adm
scoreboard players operation $to mt.tmp = $pid mt.tmp
execute unless score $from mt.tmp matches 1.. run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"No registered player is called that (from).","color":"red"}]
execute unless score $to mt.tmp matches 1.. run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"No registered player is called that (to).","color":"red"}]
# Team members' land belongs to their team, and land given to one would sit
# outside it (review fix, teams loop 1).
data modify storage mart:tmp st set value {}
execute store result storage mart:tmp st.p int 1 run scoreboard players get $to mt.tmp
execute store result score $tto mt.tmp run function mart_claim:team/area_team with storage mart:tmp st
execute if score $tto mt.tmp matches 1000001.. run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"That player (to) is in a team. Land can only be moved to someone who isn't in one; they can leave the team first.","color":"red"}]
execute if score $from mt.tmp = $to mt.tmp run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"That is the same player.","color":"red"}]

data modify storage mart:tmp tr set value {}
execute store result storage mart:tmp tr.f int 1 run scoreboard players get $from mt.tmp
execute store result storage mart:tmp tr.t int 1 run scoreboard players get $to mt.tmp
data modify storage mart:tmp cw set value {}
data modify storage mart:tmp cw.o set from storage mart:tmp tr.t
function mart_claim:util/owner_init with storage mart:tmp cw
data modify storage mart:tmp dl set value []
function mart_claim:admin/transfer_list with storage mart:tmp tr
scoreboard players set $count mt.tmp 0
execute if data storage mart:tmp dl[0] run function mart_claim:admin/transfer_step
function mart_claim:admin/transfer_counts with storage mart:tmp tr
# A rebuild in progress works from copies of the chunk lists: start it again
# so this change is counted (review fix, loop 5).
execute if data storage mart_claim:data rebuild run function mart_claim:util/regions_rebuild
function mart_claim:util/bump

scoreboard players set $k mt.tmp 106
scoreboard players set $na mt.tmp 0
scoreboard players set $nb mt.tmp 0
scoreboard players operation $own mt.tmp = $from mt.tmp
function mart_claim:util/notify
scoreboard players set $k mt.tmp 107
scoreboard players operation $na mt.tmp = $count mt.tmp
scoreboard players operation $own mt.tmp = $to mt.tmp
function mart_claim:util/notify
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Moved ","color":"green"},{"score":{"name":"$count","objective":"mt.tmp"},"color":"white"},{"text":" chunk(s).","color":"green"}]
