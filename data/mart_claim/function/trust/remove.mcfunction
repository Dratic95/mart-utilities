# mart_claim:trust/remove - [Remove] ($arg = player id).
execute unless score $arg mt.tmp matches 1..99999 run return run function mart:util/stale
scoreboard players operation $tp mt.tmp = $arg mt.tmp
execute unless function mart_claim:trust/allowed run return 0
execute store result storage mart:tmp cw.p int 1 run scoreboard players get $tp mt.tmp
scoreboard players set $has mt.tmp 0
execute store result score $has mt.tmp run function mart_claim:trust/has with storage mart:tmp cw
execute if score $has mt.tmp matches 0 run return run function mart:util/stale
function mart_claim:trust/unwrite with storage mart:tmp cw
function mart_claim:util/bump
function mart_claim:trust/menu
