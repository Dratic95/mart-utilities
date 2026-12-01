# mart_tp:cmd/spawn
# /trigger spawn -> teleport to the server spawn set by an admin.

scoreboard players set @s spawn 0
scoreboard players enable @s spawn
execute unless score #on.tp mt.cfg matches 1 run return run function mart:util/disabled
scoreboard players set $act mt.tmp 6
scoreboard players set $arg mt.tmp 0
function mart_tp:move/request
