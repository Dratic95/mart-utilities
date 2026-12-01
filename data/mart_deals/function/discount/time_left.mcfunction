# dr.when = "expired" or "Xd Yh Zm left". Input: $u (end gametime).

scoreboard players operation $left mt.tmp = $u mt.tmp
scoreboard players operation $left mt.tmp -= #now mt.tmp
execute if score $left mt.tmp matches ..0 run return run data modify storage mart:tmp dr.when set value "expired"
data modify storage mart:tmp tl2 set value {}
scoreboard players operation $x mt.tmp = $left mt.tmp
scoreboard players operation $x mt.tmp /= #1728000 mt.const
execute store result storage mart:tmp tl2.d int 1 run scoreboard players get $x mt.tmp
scoreboard players operation $x mt.tmp = $left mt.tmp
scoreboard players operation $x mt.tmp %= #1728000 mt.const
scoreboard players operation $x mt.tmp /= #72000 mt.const
execute store result storage mart:tmp tl2.h int 1 run scoreboard players get $x mt.tmp
scoreboard players operation $x mt.tmp = $left mt.tmp
scoreboard players operation $x mt.tmp %= #72000 mt.const
scoreboard players operation $x mt.tmp /= #1200 mt.const
execute store result storage mart:tmp tl2.m int 1 run scoreboard players get $x mt.tmp
function mart_deals:discount/time_text with storage mart:tmp tl2
