# mart_claim:enforce/keepout_edge
# Across the nearest edge of this chunk whose neighbour @s may enter
# (mt.cl_nd: 1 west, 2 east, 4 north, 8 south are closed), two blocks out.

execute unless function mart_claim:pos/here run return 0
scoreboard players operation $nd mt.tmp = @s mt.cl_nd
# Sides whose target is beyond the world border are never picked (stress fix).
scoreboard players operation $bc mt.tmp = #srv.bcx mt.cfg
scoreboard players operation $bt mt.tmp = $cx mt.tmp
scoreboard players operation $bt mt.tmp *= #16 mt.const
scoreboard players remove $bt mt.tmp 2
execute store result score $kb1 mt.tmp run function mart:util/border_ok
scoreboard players add $bt mt.tmp 19
execute store result score $kb2 mt.tmp run function mart:util/border_ok
scoreboard players operation $bc mt.tmp = #srv.bcz mt.cfg
scoreboard players operation $bt mt.tmp = $cz mt.tmp
scoreboard players operation $bt mt.tmp *= #16 mt.const
scoreboard players remove $bt mt.tmp 2
execute store result score $kb3 mt.tmp run function mart:util/border_ok
scoreboard players add $bt mt.tmp 19
execute store result score $kb4 mt.tmp run function mart:util/border_ok
scoreboard players set $kbest mt.tmp 99
scoreboard players set $kdir mt.tmp 0
scoreboard players operation $kd mt.tmp = $nd mt.tmp
scoreboard players operation $kd mt.tmp %= #2 mt.const
execute if score $kd mt.tmp matches 0 if score $kb1 mt.tmp matches 1 if score $lx mt.tmp < $kbest mt.tmp run function mart_claim:enforce/keepout_pick {dir:1,d:"lx"}
scoreboard players operation $kd mt.tmp = $nd mt.tmp
scoreboard players operation $kd mt.tmp /= #2 mt.const
scoreboard players operation $kd mt.tmp %= #2 mt.const
scoreboard players set $kde mt.tmp 15
scoreboard players operation $kde mt.tmp -= $lx mt.tmp
execute if score $kd mt.tmp matches 0 if score $kb2 mt.tmp matches 1 if score $kde mt.tmp < $kbest mt.tmp run function mart_claim:enforce/keepout_pick {dir:2,d:"kde"}
scoreboard players operation $kd mt.tmp = $nd mt.tmp
scoreboard players operation $kd mt.tmp /= #4 mt.const
scoreboard players operation $kd mt.tmp %= #2 mt.const
execute if score $kd mt.tmp matches 0 if score $kb3 mt.tmp matches 1 if score $lz mt.tmp < $kbest mt.tmp run function mart_claim:enforce/keepout_pick {dir:3,d:"lz"}
scoreboard players operation $kd mt.tmp = $nd mt.tmp
scoreboard players operation $kd mt.tmp /= #8 mt.const
scoreboard players operation $kd mt.tmp %= #2 mt.const
scoreboard players set $kds mt.tmp 15
scoreboard players operation $kds mt.tmp -= $lz mt.tmp
execute if score $kd mt.tmp matches 0 if score $kb4 mt.tmp matches 1 if score $kds mt.tmp < $kbest mt.tmp run function mart_claim:enforce/keepout_pick {dir:4,d:"kds"}
execute if score $kdir mt.tmp matches 0 run return 0
# Target block column: two blocks past the chosen edge, same position along it
# but kept 1..14 into the chunk, so spreadplayers' 1-block spread can't reach a
# diagonal chunk that was never checked (review fix, teams loop 2).
scoreboard players operation $kl mt.tmp = $lx mt.tmp
execute if score $kl mt.tmp matches ..0 run scoreboard players set $kl mt.tmp 1
execute if score $kl mt.tmp matches 15.. run scoreboard players set $kl mt.tmp 14
scoreboard players operation $kx mt.tmp = $cx mt.tmp
scoreboard players operation $kx mt.tmp *= #16 mt.const
scoreboard players operation $kx mt.tmp += $kl mt.tmp
scoreboard players operation $kl mt.tmp = $lz mt.tmp
execute if score $kl mt.tmp matches ..0 run scoreboard players set $kl mt.tmp 1
execute if score $kl mt.tmp matches 15.. run scoreboard players set $kl mt.tmp 14
scoreboard players operation $kz mt.tmp = $cz mt.tmp
scoreboard players operation $kz mt.tmp *= #16 mt.const
scoreboard players operation $kz mt.tmp += $kl mt.tmp
scoreboard players operation $k16 mt.tmp = $cx mt.tmp
scoreboard players operation $k16 mt.tmp *= #16 mt.const
execute if score $kdir mt.tmp matches 1 run scoreboard players operation $kx mt.tmp = $k16 mt.tmp
execute if score $kdir mt.tmp matches 1 run scoreboard players remove $kx mt.tmp 2
execute if score $kdir mt.tmp matches 2 run scoreboard players operation $kx mt.tmp = $k16 mt.tmp
execute if score $kdir mt.tmp matches 2 run scoreboard players add $kx mt.tmp 17
scoreboard players operation $k16 mt.tmp = $cz mt.tmp
scoreboard players operation $k16 mt.tmp *= #16 mt.const
execute if score $kdir mt.tmp matches 3 run scoreboard players operation $kz mt.tmp = $k16 mt.tmp
execute if score $kdir mt.tmp matches 3 run scoreboard players remove $kz mt.tmp 2
execute if score $kdir mt.tmp matches 4 run scoreboard players operation $kz mt.tmp = $k16 mt.tmp
execute if score $kdir mt.tmp matches 4 run scoreboard players add $kz mt.tmp 17
data modify storage mart:tmp ko set value {}
execute store result storage mart:tmp ko.x int 1 run scoreboard players get $kx mt.tmp
execute store result storage mart:tmp ko.z int 1 run scoreboard players get $kz mt.tmp
function mart_claim:enforce/keepout_land with storage mart:tmp ko
