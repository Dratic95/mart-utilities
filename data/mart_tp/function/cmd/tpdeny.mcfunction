# mart_tp:cmd/tpdeny - /trigger tpdeny

scoreboard players set @s tpdeny 0
scoreboard players enable @s tpdeny
execute unless score #on.tp mt.cfg matches 1 run return run function mart:util/disabled
function mart_tp:request/deny
