# mart_claim:cmd/claim - /trigger claim claims the chunk you stand in.

scoreboard players set @s claim 0
scoreboard players enable @s claim
execute unless score #on.claim mt.cfg matches 1 run return run function mart:util/disabled
function mart_claim:util/as_default
function mart_claim:util/select_here
function mart_claim:claim/try
