# Does area ka[0] (not @s's own) plus its strip overlap $kx1..$kx2, $kz1..$kz2?
execute store result score $b mt.tmp run data get storage mart:tmp ka[0].owner
execute if score $b mt.tmp = $cme mt.tmp run return 0
# A teammate's area is fine too.
data modify storage mart:tmp st set value {}
execute store result storage mart:tmp st.p int 1 run scoreboard players get $b mt.tmp
execute store result score $bt mt.tmp run function mart_claim:team/area_team with storage mart:tmp st
execute if score $bt mt.tmp = $cteam mt.tmp run return 0
execute store result score $b mt.tmp run data get storage mart:tmp ka[0].x2
scoreboard players operation $b mt.tmp += #area.lock mt.cfg
execute if score $b mt.tmp < $kx1 mt.tmp run return 0
execute store result score $b mt.tmp run data get storage mart:tmp ka[0].x1
scoreboard players operation $b mt.tmp -= #area.lock mt.cfg
execute if score $b mt.tmp > $kx2 mt.tmp run return 0
execute store result score $b mt.tmp run data get storage mart:tmp ka[0].z2
scoreboard players operation $b mt.tmp += #area.lock mt.cfg
execute if score $b mt.tmp < $kz1 mt.tmp run return 0
execute store result score $b mt.tmp run data get storage mart:tmp ka[0].z1
scoreboard players operation $b mt.tmp -= #area.lock mt.cfg
execute if score $b mt.tmp > $kz2 mt.tmp run return 0
execute store result score $ahit mt.tmp run data get storage mart:tmp ka[0].id
