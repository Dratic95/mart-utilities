# One map square ($mc 0-6, west to east), added to mart:tmp mr.
scoreboard players operation $qx mt.tmp = @s mt.cl_mx
scoreboard players operation $qx mt.tmp += $mc mt.tmp
scoreboard players remove $qx mt.tmp 3
function mart_claim:lookup/rights
function mart_claim:util/category
data modify storage mart:tmp mc set value {c:"dark_gray",lc:"dark_gray",l:"Wilderness",h:"Click for details"}
execute if score $cat mt.tmp matches 1 run data modify storage mart:tmp mc merge value {c:"green",lc:"green",l:"Your land"}
execute if score $cat mt.tmp matches 2 run data modify storage mart:tmp mc merge value {c:"gold",lc:"gold",l:"Server land"}
execute if score $cat mt.tmp matches 3 run data modify storage mart:tmp mc merge value {c:"aqua",lc:"aqua",l:"Land where you are trusted"}
# Labels go inside a single-quoted string in map/cell_add: no apostrophes.
execute if score $cat mt.tmp matches 4 run data modify storage mart:tmp mc merge value {c:"red",lc:"red",l:"Owned by another player"}
execute if score $mr mt.tmp matches 3 if score $mc mt.tmp matches 3 run data modify storage mart:tmp mc merge value {c:"white",h:"You are here. Click for details"}
execute store result storage mart:tmp mc.x int 1 run scoreboard players get $qx mt.tmp
execute store result storage mart:tmp mc.z int 1 run scoreboard players get $qz mt.tmp
scoreboard players operation $code mt.tmp = $mr mt.tmp
scoreboard players operation $code mt.tmp *= #7 mt.const
scoreboard players operation $code mt.tmp += $mc mt.tmp
scoreboard players add $code mt.tmp 60300000
execute store result storage mart:tmp mc.code int 1 run scoreboard players get $code mt.tmp
function mart_claim:map/cell_add with storage mart:tmp mc
scoreboard players add $mc mt.tmp 1
execute if score $mc mt.tmp matches ..6 run function mart_claim:map/cell
