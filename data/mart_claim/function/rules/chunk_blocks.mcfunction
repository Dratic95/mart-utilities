# mart_claim:rules/chunk_blocks - visitors' block level on the chunk ($arg 0 none, 1 use, 2 build).
execute unless score $arg mt.tmp matches 0..2 run return run function mart:util/stale
execute unless function mart_claim:rules/chunk_load run return 0
scoreboard players operation $ve mt.tmp = $v mt.tmp
scoreboard players operation $ve mt.tmp %= #2 mt.const
scoreboard players operation $v mt.tmp = $arg mt.tmp
scoreboard players operation $v mt.tmp *= #2 mt.const
scoreboard players operation $v mt.tmp += $ve mt.tmp
function mart_claim:rules/chunk_save
