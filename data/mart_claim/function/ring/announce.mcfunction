# mart_claim:ring/announce
# Action-bar note when @s walks onto someone's land or back into the wild.

execute if score @s mt.cl_o matches -1 run return run title @s actionbar {"text":"Wilderness","color":"gray"}
execute if score @s mt.cl_o = @s mt.id run return run title @s actionbar {"text":"Your land","color":"green"}
execute if score @s mt.cl_o = @s mt.team run return run title @s actionbar {"text":"Your team's land","color":"green"}
scoreboard players operation $rp mt.tmp = @s mt.cl_p
function mart_claim:util/rights_text
execute if score @s mt.cl_o matches 0 run return run title @s actionbar ["",{"text":"Server land","color":"gold"},{"text":"  You can: ","color":"gray"},{"nbt":"rt","storage":"mart:tmp","color":"white"}]
scoreboard players operation $o mt.tmp = @s mt.cl_o
function mart_claim:util/oname
function mart_claim:ring/announce_owner with storage mart:tmp on
