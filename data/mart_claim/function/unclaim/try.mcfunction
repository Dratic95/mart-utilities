# mart_claim:unclaim/try
# Gives up the selected chunk. Owners can always do it; moderators can do it
# for the land they are moderating (the owner is told). Context: as the player.

execute unless function mart_claim:util/acting run return 0
scoreboard players operation $dc mt.tmp = @s mt.cl_sd
scoreboard players operation $cme mt.tmp = @s mt.id
execute unless function mart_claim:lookup/setup run return run function mart:util/stale
scoreboard players operation $qx mt.tmp = @s mt.cl_sx
scoreboard players operation $qz mt.tmp = @s mt.cl_sz
function mart_claim:lookup/rights
execute if score $o mt.tmp matches -1 run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"That chunk isn't claimed.","color":"red"}]
execute unless score $o mt.tmp = $own mt.tmp run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"That chunk isn't part of the land you are managing.","color":"red"}]

# Team members may only unclaim chunks they claimed themselves.
execute store result score $cby mt.tmp run data get storage mart:tmp ce.by
execute if score $own mt.tmp matches 1000001.. if score $role mt.tmp matches ..0 unless score $cby mt.tmp = @s mt.id run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Only team officers can unclaim chunks another member claimed.","color":"red"}]
data modify storage mart:tmp cw set value {}
data modify storage mart:tmp cw.d set from storage mart:tmp rq.d
data modify storage mart:tmp cw.x set from storage mart:tmp rq.x
data modify storage mart:tmp cw.z set from storage mart:tmp rq.z
execute store result storage mart:tmp cw.o int 1 run scoreboard players get $own mt.tmp
function mart_claim:unclaim/write with storage mart:tmp cw
function mart_claim:util/bump

scoreboard players set $k mt.tmp 104
scoreboard players operation $na mt.tmp = $qx mt.tmp
scoreboard players operation $nb mt.tmp = $qz mt.tmp
function mart_claim:util/notify
execute if score $own mt.tmp = @s mt.id run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Unclaimed chunk ","color":"gray"},{"nbt":"cw.x","storage":"mart:tmp","color":"white"},{"text":", ","color":"gray"},{"nbt":"cw.z","storage":"mart:tmp","color":"white"},{"text":". ","color":"gray"},{"text":"[Claim it back]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 60100001"}}]
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Unclaimed chunk ","color":"gray"},{"nbt":"cw.x","storage":"mart:tmp","color":"white"},{"text":", ","color":"gray"},{"nbt":"cw.z","storage":"mart:tmp","color":"white"},{"text":". The owner has been told.","color":"gray"}]
