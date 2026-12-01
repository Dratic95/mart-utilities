# mart_claim:trust/set_blocks - a trusted player's block level ($arg = player * 10 + 0/1/2).
execute unless function mart_claim:trust/edit_load run return 0
execute unless score $ch mt.tmp matches 0..2 run return run function mart:util/stale
scoreboard players operation $ve mt.tmp = $v mt.tmp
scoreboard players operation $ve mt.tmp %= #2 mt.const
scoreboard players operation $v mt.tmp = $ch mt.tmp
scoreboard players operation $v mt.tmp *= #2 mt.const
scoreboard players operation $v mt.tmp += $ve mt.tmp
execute store result storage mart:tmp cw.b int 1 run scoreboard players get $v mt.tmp
function mart_claim:trust/write with storage mart:tmp cw
function mart_claim:util/bump
function mart_claim:trust/menu
