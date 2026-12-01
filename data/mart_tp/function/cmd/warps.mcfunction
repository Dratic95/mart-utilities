# mart_tp:cmd/warps - /trigger warps opens the warp list

scoreboard players set @s warps 0
scoreboard players enable @s warps
execute unless score #on.tp mt.cfg matches 1 run return run function mart:util/disabled
function mart_tp:warp/menu
