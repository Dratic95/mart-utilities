# mart_claim:enforce/keepout_spawn
# Nowhere else to go (surrounded by private land, no saved spot): server spawn,
# unless spawn itself is on land that keeps @s out. Then @s stays put rather
# than being sent back and forth every tick (review fix, teams loop 1).
data modify storage mart:tmp dest set value {}
data modify storage mart:tmp dest.dim set from storage mart_tp:data spawn.dim
# Block x/z: x*100 then a floored division, so -12.5 gives block -13.
execute store result score $kbx mt.tmp run data get storage mart_tp:data spawn.x 100
execute store result score $kbz mt.tmp run data get storage mart_tp:data spawn.z 100
scoreboard players operation $kbx mt.tmp /= #100 mt.const
scoreboard players operation $kbz mt.tmp /= #100 mt.const
execute store result storage mart:tmp dest.bx int 1 run scoreboard players get $kbx mt.tmp
execute store result storage mart:tmp dest.bz int 1 run scoreboard players get $kbz mt.tmp
execute if function mart_claim:api/entry_blocked_dest run return 0
function mart_tp:move/to_pos with storage mart_tp:data spawn
scoreboard players set $kdone mt.tmp 1
