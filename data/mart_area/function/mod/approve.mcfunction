# mart_area:mod/approve - makes pending area $aid live.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:util/load
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
execute unless data storage mart:tmp ar{status:0} run return run function mart:util/stale
# Land may have been claimed under it since the request was made.
execute store result score $ax1 mt.tmp run data get storage mart:tmp ar.x1
execute store result score $az1 mt.tmp run data get storage mart:tmp ar.z1
execute store result score $ax2 mt.tmp run data get storage mart:tmp ar.x2
execute store result score $az2 mt.tmp run data get storage mart:tmp ar.z2
execute store result score $aown mt.tmp run data get storage mart:tmp ar.owner
data modify storage mart:tmp kd set from storage mart:tmp ar.dim
scoreboard players set $khit mt.tmp 0
execute if score #on.claim mt.cfg matches 1 store result score $khit mt.tmp run function mart_claim:api/area_conflict
execute if score $khit mt.tmp matches 1 run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Can't approve: another player has claimed land under this area (or its strip) since the request was made. Deny it, or ask them to unclaim.","color":"red"}]
data modify storage mart:tmp ar.status set value 1
function mart_area:util/save
function mart_area:index/add
scoreboard players set $k mt.tmp 1
scoreboard players set $b mt.tmp 0
function mart_area:util/notify_owner
tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Area #","color":"gray"},{"score":{"name":"$aid","objective":"mt.tmp"},"color":"white"},{"text":" approved. It is protected from now on.","color":"green"}]
