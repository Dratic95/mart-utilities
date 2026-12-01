# mart_area:cmd/areas - /trigger areas opens the areas menu.

scoreboard players set @s areas 0
scoreboard players enable @s areas
execute unless score #on.area mt.cfg matches 1 run return run function mart:util/disabled
function mart_area:menu
