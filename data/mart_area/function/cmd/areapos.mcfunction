# mart_area:cmd/areapos
# /trigger areapos (or set 1) -> corner 1 here;  /trigger areapos set 2 -> corner 2

scoreboard players operation $n mt.tmp = @s areapos
scoreboard players set @s areapos 0
scoreboard players enable @s areapos
execute unless score #on.area mt.cfg matches 1 run return run function mart:util/disabled
execute unless score $n mt.tmp matches 1..2 run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Use /trigger areapos set 1 or /trigger areapos set 2.","color":"red"}]
function mart_area:request/corner
