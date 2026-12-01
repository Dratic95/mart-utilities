# mart_claim:ring/any_near
# 1 if anything is claimed in the regions under chunks $cx-1..$cx+1 and
# $cz-1..$cz+1 (one to four regions). Dimension from mart:tmp rq.d.

# Index not built yet (util/regions_rebuild runs after load): look everywhere.
execute unless data storage mart_claim:data rv run return 1
scoreboard players operation $rx1 mt.tmp = $cx mt.tmp
scoreboard players remove $rx1 mt.tmp 1
scoreboard players operation $rx1 mt.tmp /= #8 mt.const
scoreboard players operation $rx2 mt.tmp = $cx mt.tmp
scoreboard players add $rx2 mt.tmp 1
scoreboard players operation $rx2 mt.tmp /= #8 mt.const
scoreboard players operation $rz1 mt.tmp = $cz mt.tmp
scoreboard players remove $rz1 mt.tmp 1
scoreboard players operation $rz1 mt.tmp /= #8 mt.const
scoreboard players operation $rz2 mt.tmp = $cz mt.tmp
scoreboard players add $rz2 mt.tmp 1
scoreboard players operation $rz2 mt.tmp /= #8 mt.const
data modify storage mart:tmp rg set value {}
data modify storage mart:tmp rg.d set from storage mart:tmp rq.d
execute store result storage mart:tmp rg.x int 1 run scoreboard players get $rx1 mt.tmp
execute store result storage mart:tmp rg.z int 1 run scoreboard players get $rz1 mt.tmp
execute store result score $rgc mt.tmp run function mart_claim:ring/region_count with storage mart:tmp rg
execute if score $rgc mt.tmp matches 1.. run return 1
execute unless score $rx2 mt.tmp = $rx1 mt.tmp store result storage mart:tmp rg.x int 1 run scoreboard players get $rx2 mt.tmp
execute unless score $rx2 mt.tmp = $rx1 mt.tmp store result score $rgc mt.tmp run function mart_claim:ring/region_count with storage mart:tmp rg
execute if score $rgc mt.tmp matches 1.. run return 1
execute if score $rz2 mt.tmp = $rz1 mt.tmp run return 0
execute store result storage mart:tmp rg.z int 1 run scoreboard players get $rz2 mt.tmp
execute store result score $rgc mt.tmp run function mart_claim:ring/region_count with storage mart:tmp rg
execute if score $rgc mt.tmp matches 1.. run return 1
execute if score $rx2 mt.tmp = $rx1 mt.tmp run return 0
execute store result storage mart:tmp rg.x int 1 run scoreboard players get $rx1 mt.tmp
execute store result score $rgc mt.tmp run function mart_claim:ring/region_count with storage mart:tmp rg
execute if score $rgc mt.tmp matches 1.. run return 1
return 0
