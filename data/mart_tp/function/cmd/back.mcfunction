# mart_tp:cmd/back
# /trigger back -> return to where you were before your last teleport or death.

scoreboard players set @s back 0
scoreboard players enable @s back
execute unless score #on.tp mt.cfg matches 1 run return run function mart:util/disabled
scoreboard players set $act mt.tmp 5
scoreboard players set $arg mt.tmp 0
function mart_tp:move/request
