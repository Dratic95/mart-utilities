# mart_claim:cmd/unclaim - /trigger unclaim gives up the chunk you stand in.

scoreboard players set @s unclaim 0
scoreboard players enable @s unclaim
execute unless score #on.claim mt.cfg matches 1 run return run function mart:util/disabled
function mart_claim:util/as_default
function mart_claim:util/select_here
function mart_claim:unclaim/try
