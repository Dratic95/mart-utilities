# mart_claim:enforce/tick
# -----------------------------------------------------------------------------
# Per-tick check of a hot player. Their position is only read when it
# matters: next to land with fewer rights, in a force window, or after a rule
# change. Context: as/at the player.
# -----------------------------------------------------------------------------

execute if score @s mt.cl_force matches 1.. run scoreboard players remove @s mt.cl_force 1
scoreboard players set $loc mt.tmp 0
execute if entity @s[tag=mt.cl_fence] run scoreboard players set $loc mt.tmp 1
execute if score @s mt.cl_force matches 1.. run scoreboard players set $loc mt.tmp 1
execute unless score @s mt.cl_rev = #rev mt.cl_rev run scoreboard players set $loc mt.tmp 1
# A fenced player still in the block their fence was worked out for doesn't
# need a new position read (performance pass: the read is the costly part).
execute if score $loc mt.tmp matches 1 unless score @s mt.cl_force matches 1.. if score @s mt.cl_rev = #rev mt.cl_rev run function mart_claim:enforce/still
# Still in the same block and in the wilderness (full rights, only fenced):
# nothing can have changed since the last tick.
execute if score $loc mt.tmp matches 0 if entity @s[tag=mt.cl_fence] if score @s mt.cl_p matches 5 run return 0
execute if score $loc mt.tmp matches 1 unless function mart_claim:enforce/locate run return 0
function mart_claim:enforce/decide
# Land that keeps @s out: remember the last spot outside, send them out if in.
execute if score $loc mt.tmp matches 1 if entity @s[tag=mt.cl_nearno] unless score @s mt.cl_no matches 1 run function mart_claim:enforce/save_out
execute if score @s mt.cl_no matches 1 unless function mart_claim:enforce/pass_entry run function mart_claim:enforce/keepout
# Nothing left to watch: back to the once-a-second pass.
execute unless score @s mt.cl_force matches 1.. run function mart_claim:util/hot_state
