# mart_claim:cmd/claims - /trigger claims opens the land menu.

scoreboard players set @s claims 0
scoreboard players enable @s claims
execute unless score #on.claim mt.cfg matches 1 run return run function mart:util/disabled
function mart_claim:util/as_default
function mart_claim:menu/main
