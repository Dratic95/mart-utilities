# mart_claim:cmd/trust - /trigger trust opens your trust list.

scoreboard players set @s trust 0
scoreboard players enable @s trust
execute unless score #on.claim mt.cfg matches 1 run return run function mart:util/disabled
function mart_claim:util/as_default
function mart_claim:trust/menu
