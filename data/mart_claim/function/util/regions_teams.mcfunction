# mart_claim:util/regions_teams
# util/tids_migrate: lists teams $rti..$rtb-1 that still exist. Team ids are
# handed out in order from 1000001 (tnext).
execute store result storage mart:tmp rti.id int 1 run scoreboard players get $rti mt.tmp
function mart_claim:util/tids_add with storage mart:tmp rti
scoreboard players add $rti mt.tmp 1
execute if score $rti mt.tmp < $rtb mt.tmp run function mart_claim:util/regions_teams
