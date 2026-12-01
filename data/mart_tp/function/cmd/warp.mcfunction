# mart_tp:cmd/warp
# /trigger warp            -> warp #1
# /trigger warp set <id>   -> warp #id

scoreboard players operation $warp mt.tmp = @s warp
scoreboard players set @s warp 0
scoreboard players enable @s warp
execute unless score #on.tp mt.cfg matches 1 run return run function mart:util/disabled
function mart_tp:warp/go
