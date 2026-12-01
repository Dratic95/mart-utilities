# mart_claim:util/stats
# Land of owner $own: $n chunks claimed, $b bought, $al may be claimed in all.
execute if score $own mt.tmp matches 1000001.. run return run function mart_claim:team/pool
data modify storage mart:tmp os set value {}
execute store result storage mart:tmp os.o int 1 run scoreboard players get $own mt.tmp
scoreboard players set $n mt.tmp 0
scoreboard players set $b mt.tmp 0
function mart_claim:util/stats_m with storage mart:tmp os
scoreboard players operation $al mt.tmp = #cl.free mt.cfg
scoreboard players operation $al mt.tmp += $b mt.tmp
scoreboard players operation $al mt.tmp < #cl.max mt.cfg
