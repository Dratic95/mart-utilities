# mart_tp:cmd/home
# /trigger home            -> home 1
# /trigger home set <n>    -> home n

scoreboard players operation $slot mt.tmp = @s home
scoreboard players set @s home 0
scoreboard players enable @s home
execute unless score #on.tp mt.cfg matches 1 run return run function mart:util/disabled
function mart_tp:home/go
