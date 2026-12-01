# Lists everyone with a running pass and how long it has left.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:manage/load_owned
execute if score $ok mt.tmp matches 0 run return 0
tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Pass holders","color":"white"}]
data modify storage mart:tmp hp set from storage mart:tmp ar.passes
scoreboard players set $holders mt.tmp 0
function mart_area:util/page_start
execute if data storage mart:tmp hp[0] run function mart_area:manage/holders_step
data remove storage mart:tmp hp
function mart_area:util/page_nav {code:409}
execute if score $holders mt.tmp matches 0 run tellraw @s ["",{"text":"  Nobody has a pass right now.","color":"dark_gray"}]
