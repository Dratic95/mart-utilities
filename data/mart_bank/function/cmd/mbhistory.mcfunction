# mart_bank:cmd/mbhistory - /trigger mbhistory

scoreboard players set @s mbhistory 0
scoreboard players enable @s mbhistory
execute unless score #on.bank mt.cfg matches 1 run return run function mart:util/disabled
function mart_bank:history/show
