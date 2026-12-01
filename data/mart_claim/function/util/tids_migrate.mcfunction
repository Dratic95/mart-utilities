# mart_claim:util/tids_migrate
# -----------------------------------------------------------------------------
# One-time upgrade for worlds made before tids existed: lists the teams that
# still exist, checking up to 2,000 ids per tick from tidsm to tnext-1. When it
# is done the region index is rebuilt so team land is counted (review fix, teams loop 4).
# -----------------------------------------------------------------------------
execute store result score $rti mt.tmp run data get storage mart_claim:data tidsm
execute store result score $rtn mt.tmp run data get storage mart_claim:data tnext
scoreboard players operation $rtb mt.tmp = $rti mt.tmp
scoreboard players add $rtb mt.tmp 2000
scoreboard players operation $rtb mt.tmp < $rtn mt.tmp
execute if score $rti mt.tmp < $rtb mt.tmp run function mart_claim:util/regions_teams
execute store result storage mart_claim:data tidsm int 1 run scoreboard players get $rti mt.tmp
execute if score $rti mt.tmp < $rtn mt.tmp run return run schedule function mart_claim:util/tids_migrate 1t replace
data remove storage mart_claim:data tidsm
function mart_claim:util/regions_rebuild
