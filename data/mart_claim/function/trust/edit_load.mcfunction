# mart_claim:trust/edit_load
# For the row buttons: $arg = player * 10 + choice. Output: $tp, $ch, $v and
# mart:tmp cw {o, p}. Returns 0 (after saying why) if it is out of date.

scoreboard players operation $tp mt.tmp = $arg mt.tmp
scoreboard players operation $tp mt.tmp /= #10 mt.const
scoreboard players operation $ch mt.tmp = $arg mt.tmp
scoreboard players operation $ch mt.tmp %= #10 mt.const
execute unless function mart_claim:trust/allowed run return 0
execute store result storage mart:tmp cw.p int 1 run scoreboard players get $tp mt.tmp
scoreboard players set $has mt.tmp 0
execute store result score $has mt.tmp run function mart_claim:trust/get with storage mart:tmp cw
execute if score $has mt.tmp matches 0 run return run function mart_shop:util/stale0
return 1
