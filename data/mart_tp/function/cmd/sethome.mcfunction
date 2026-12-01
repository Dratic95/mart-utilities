# mart_tp:cmd/sethome
# /trigger sethome         -> save home 1 here
# /trigger sethome set <n> -> save home n here

scoreboard players operation $slot mt.tmp = @s sethome
scoreboard players set @s sethome 0
scoreboard players enable @s sethome
execute unless score #on.tp mt.cfg matches 1 run return run function mart:util/disabled
function mart_tp:home/set
