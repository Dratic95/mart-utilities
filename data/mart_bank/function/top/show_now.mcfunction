# mart_bank:top/show_now
# Prints the cached top list to @s. Context: as the player.

execute unless data storage mart_bank:data top[0] run return run tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"Nobody has any Mart Bucks yet.","color":"gray"}]
tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"Richest players","color":"white"}]
data modify storage mart:tmp tl set value {}
data modify storage mart:tmp tl.rows set from storage mart_bank:data top
scoreboard players set $rank mt.tmp 1
function mart_bank:top/show_step
data remove storage mart:tmp tl
