# mart_claim:rules/chunk_entities - visitors may use entities on the chunk ($arg 0 / 1).
execute unless score $arg mt.tmp matches 0..1 run return run function mart:util/stale
execute unless function mart_claim:rules/chunk_load run return 0
scoreboard players operation $ve mt.tmp = $v mt.tmp
scoreboard players operation $ve mt.tmp %= #2 mt.const
scoreboard players operation $v mt.tmp -= $ve mt.tmp
scoreboard players operation $v mt.tmp += $arg mt.tmp
function mart_claim:rules/chunk_save
