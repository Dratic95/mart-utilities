# The selected chunk belongs to someone else ($o).
execute if score $o mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"That chunk is server land.","color":"red"}]
function mart_claim:util/oname
function mart_claim:claim/taken_msg with storage mart:tmp on
