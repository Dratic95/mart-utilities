# mart_claim:util/as_default
# The land a player manages from their own menus: their team's when they are
# in one, otherwise their own.
function mart_claim:team/my
scoreboard players operation @s mt.cl_as = @s mt.id
execute if score $tmy mt.tmp matches 1000001.. run scoreboard players operation @s mt.cl_as = $tmy mt.tmp
