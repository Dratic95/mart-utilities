# One area of the list mart:tmp arc (team/area_recheck).
execute store result score $ax1 mt.tmp run data get storage mart:tmp arc[0].x1
execute store result score $az1 mt.tmp run data get storage mart:tmp arc[0].z1
execute store result score $ax2 mt.tmp run data get storage mart:tmp arc[0].x2
execute store result score $az2 mt.tmp run data get storage mart:tmp arc[0].z2
execute store result score $aown mt.tmp run data get storage mart:tmp arc[0].owner
data modify storage mart:tmp kd set from storage mart:tmp arc[0].dim
execute store result score $khit mt.tmp run function mart_claim:api/area_conflict
execute if score $khit mt.tmp matches 1.. run function mart_claim:team/area_flag with storage mart:tmp arc[0]
data remove storage mart:tmp arc[0]
execute if data storage mart:tmp arc[0] run function mart_claim:team/area_recheck_step
