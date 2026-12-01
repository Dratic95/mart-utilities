# mart_tp:home/menu
# Lists every home slot with Go / Move here / Delete buttons.
# Context: as the player.

tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Your homes","color":"white"}]
data modify storage mart:tmp hm set value {}
execute store result storage mart:tmp hm.p int 1 run scoreboard players get @s mt.id
scoreboard players set $n mt.tmp 1
function mart_tp:home/menu_step
