# mart_claim:team/sync
# Brings @s's cached team score (mt.team) in line with the team storage.
# Runs on join and after every team change that involves them.
function mart_claim:team/my
scoreboard players reset @s mt.team
execute if score $tmy mt.tmp matches 1000001.. run scoreboard players operation @s mt.team = $tmy mt.tmp
