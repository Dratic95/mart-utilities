# mart_claim:api/area_conflict
# -----------------------------------------------------------------------------
# Area requests: 1 if any chunk under the area box $ax1 $az1 .. $ax2 $az2
# grown by the lock strip, in dimension mart:tmp kd, is claimed by anyone
# other than $aown. Used before a request is sent and before it is approved.
# -----------------------------------------------------------------------------

scoreboard players set $dc mt.tmp 0
execute if data storage mart:tmp {kd:"minecraft:overworld"} run scoreboard players set $dc mt.tmp 1
execute if data storage mart:tmp {kd:"minecraft:the_nether"} run scoreboard players set $dc mt.tmp 2
execute if data storage mart:tmp {kd:"minecraft:the_end"} run scoreboard players set $dc mt.tmp 3
scoreboard players set $cme mt.tmp -1
# The owner's team counts as the owner.
data modify storage mart:tmp st set value {}
execute store result storage mart:tmp st.p int 1 run scoreboard players get $aown mt.tmp
execute store result score $aownt mt.tmp run function mart_claim:team/area_team with storage mart:tmp st
execute unless function mart_claim:lookup/setup run return 0

# Chunk range covered by the box and its strip
scoreboard players operation $kx1 mt.tmp = $ax1 mt.tmp
scoreboard players operation $kx1 mt.tmp -= #area.lock mt.cfg
scoreboard players operation $kx1 mt.tmp /= #16 mt.const
scoreboard players operation $kx2 mt.tmp = $ax2 mt.tmp
scoreboard players operation $kx2 mt.tmp += #area.lock mt.cfg
scoreboard players operation $kx2 mt.tmp /= #16 mt.const
scoreboard players operation $kz1 mt.tmp = $az1 mt.tmp
scoreboard players operation $kz1 mt.tmp -= #area.lock mt.cfg
scoreboard players operation $kz1 mt.tmp /= #16 mt.const
scoreboard players operation $kz2 mt.tmp = $az2 mt.tmp
scoreboard players operation $kz2 mt.tmp += #area.lock mt.cfg
scoreboard players operation $kz2 mt.tmp /= #16 mt.const

scoreboard players set $khit mt.tmp 0
scoreboard players operation $qz mt.tmp = $kz1 mt.tmp
function mart_claim:api/conflict_row
return run scoreboard players get $khit mt.tmp
