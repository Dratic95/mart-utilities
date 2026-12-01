# mart_bank:cmd/deposit - /trigger deposit opens the deposit menu.

scoreboard players set @s deposit 0
scoreboard players enable @s deposit
execute unless score #on.bank mt.cfg matches 1 run return run function mart:util/disabled
function mart_bank:deposit/menu
