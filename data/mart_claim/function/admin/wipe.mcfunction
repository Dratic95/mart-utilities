# mart_claim:admin/wipe
# -----------------------------------------------------------------------------
# OP: /function mart_claim:admin/wipe {player:"Steve"}
# Removes all of a player's land and the trust they gave others. Their bought
# allowance stays.
# -----------------------------------------------------------------------------

$data modify storage mart:tmp adm set value {player:"$(player)"}
function mart_bank:admin/lookup with storage mart:tmp adm
execute unless score $pid mt.tmp matches 1.. run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"No registered player has that name.","color":"red"}]
data modify storage mart:tmp tr set value {}
execute store result storage mart:tmp tr.f int 1 run scoreboard players get $pid mt.tmp
data modify storage mart:tmp dl set value []
function mart_claim:admin/transfer_list with storage mart:tmp tr
# Only chunks that are still theirs (stale entries are skipped) (review fix, teams loop 2).
scoreboard players set $count mt.tmp 0
execute if data storage mart:tmp dl[0] run function mart_claim:admin/wipe_own_step
data modify storage mart:tmp tl set value []
function mart_claim:admin/wipe_trust_list with storage mart:tmp tr
execute if data storage mart:tmp tl[0] run function mart_claim:admin/wipe_trust_step
function mart_claim:admin/wipe_owner with storage mart:tmp tr
# A team member: also the team chunks they claimed (review fix, teams loop 1).
data modify storage mart:tmp st set value {}
execute store result storage mart:tmp st.p int 1 run scoreboard players get $pid mt.tmp
execute store result score $wtm mt.tmp run function mart_claim:team/area_team with storage mart:tmp st
execute if score $wtm mt.tmp matches 1000001.. run function mart_claim:team/wipe_member
# A rebuild in progress works from copies of the chunk lists: start it again
# so this change is counted (review fix, loop 5).
execute if data storage mart_claim:data rebuild run function mart_claim:util/regions_rebuild
function mart_claim:util/bump
scoreboard players operation $own mt.tmp = $pid mt.tmp
scoreboard players set $k mt.tmp 105
scoreboard players set $na mt.tmp 0
scoreboard players set $nb mt.tmp 0
function mart_claim:util/notify
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Removed ","color":"green"},{"score":{"name":"$count","objective":"mt.tmp"},"color":"white"},{"text":" chunk(s) and their trust list.","color":"green"}]
