# mart_claim:cmd/team - /trigger team opens the team menu.

scoreboard players set @s team 0
scoreboard players enable @s team
execute unless score #on.claim mt.cfg matches 1 run return run function mart:util/disabled
function mart_claim:team/menu
