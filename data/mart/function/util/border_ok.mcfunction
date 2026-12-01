# mart:util/border_ok
# Returns 1 if coordinate $bt is at least 2 blocks inside the world border on
# the axis whose centre is $bc (#srv.bcx or #srv.bcz), else 0.

execute store result score $wbh mt.tmp run worldborder get
scoreboard players operation $wbh mt.tmp /= #2 mt.const
scoreboard players remove $wbh mt.tmp 2
scoreboard players operation $wbc mt.tmp = $bc mt.tmp
# The Nether's border has the same size, centred at the overworld centre / 8.
execute if dimension minecraft:the_nether run scoreboard players operation $wbc mt.tmp /= #8 mt.const
scoreboard players operation $wbd mt.tmp = $bt mt.tmp
scoreboard players operation $wbd mt.tmp -= $wbc mt.tmp
execute if score $wbd mt.tmp matches ..-1 run scoreboard players operation $wbd mt.tmp *= #-1 mt.const
execute if score $wbd mt.tmp > $wbh mt.tmp run return 0
return 1
