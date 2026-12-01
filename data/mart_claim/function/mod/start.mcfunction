# mart_claim:mod/start
# Staff (mt.mod or mt.admin): manage the land that owns the selected chunk.

execute unless entity @s[tag=mt.mod] unless entity @s[tag=mt.admin] run return run function mart:util/no_permission
scoreboard players operation $dc mt.tmp = @s mt.cl_sd
scoreboard players operation $cme mt.tmp = @s mt.id
execute unless function mart_claim:lookup/setup run return run function mart:util/stale
scoreboard players operation $qx mt.tmp = @s mt.cl_sx
scoreboard players operation $qz mt.tmp = @s mt.cl_sz
function mart_claim:lookup/rights
execute if score $o mt.tmp matches -1 run return run function mart:util/stale
execute if score $o mt.tmp = $cme mt.tmp run return run function mart:util/stale
scoreboard players operation @s mt.cl_as = $o mt.tmp
function mart_claim:mod/banner
