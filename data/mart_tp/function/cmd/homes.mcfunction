# mart_tp:cmd/homes - /trigger homes opens the homes menu

scoreboard players set @s homes 0
scoreboard players enable @s homes
execute unless score #on.tp mt.cfg matches 1 run return run function mart:util/disabled
function mart_tp:home/menu
