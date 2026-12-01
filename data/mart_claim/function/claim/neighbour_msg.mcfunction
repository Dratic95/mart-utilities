# The chunk touches land of $nhit, who doesn't trust @s.
execute if score $nhit mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"That chunk touches server land. Ask a moderator.","color":"red"}]
scoreboard players operation $o mt.tmp = $nhit mt.tmp
function mart_claim:util/oname
function mart_claim:claim/neighbour_msg_m with storage mart:tmp on
