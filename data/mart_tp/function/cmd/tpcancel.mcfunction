# mart_tp:cmd/tpcancel - /trigger tpcancel

scoreboard players set @s tpcancel 0
scoreboard players enable @s tpcancel
execute unless score #on.tp mt.cfg matches 1 run return run function mart:util/disabled
function mart_tp:request/cancel
