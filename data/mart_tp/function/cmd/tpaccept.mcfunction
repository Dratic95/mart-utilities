# mart_tp:cmd/tpaccept - /trigger tpaccept

scoreboard players set @s tpaccept 0
scoreboard players enable @s tpaccept
execute unless score #on.tp mt.cfg matches 1 run return run function mart:util/disabled
function mart_tp:request/accept
