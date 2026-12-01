# Macro args: d, x, z (region). Adds $rgd to its count; an empty region is removed.
scoreboard players set $rgc mt.tmp 0
$execute store result score $rgc mt.tmp run data get storage mart_claim:data regions."$(d).$(x).$(z)"
scoreboard players operation $rgc mt.tmp += $rgd mt.tmp
$execute if score $rgc mt.tmp matches ..0 run return run data remove storage mart_claim:data regions."$(d).$(x).$(z)"
$execute store result storage mart_claim:data regions."$(d).$(x).$(z)" int 1 run scoreboard players get $rgc mt.tmp
