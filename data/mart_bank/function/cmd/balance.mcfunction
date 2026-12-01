# mart_bank:cmd/balance - /trigger balance

scoreboard players set @s balance 0
scoreboard players enable @s balance
execute unless score #on.bank mt.cfg matches 1 run return run function mart:util/disabled
function mart_bank:menu
