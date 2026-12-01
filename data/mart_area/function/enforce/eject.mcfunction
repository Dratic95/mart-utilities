# mart_area:enforce/eject
# -----------------------------------------------------------------------------
# Sends @s out of area id: back to their last safe spot when it is still
# valid (same dimension, within 64 blocks), otherwise to the nearest edge,
# just outside the no-interact strip, on solid ground.
# Macro args: the hot index entry. Context: as/at the player.
# -----------------------------------------------------------------------------

ride @s dismount
data modify storage mart:tmp ej set value {}
data modify storage mart:tmp ej.pos set from entity @s Pos
execute store result score $cx mt.tmp run data get storage mart:tmp ej.pos[0] 100
execute store result score $cz mt.tmp run data get storage mart:tmp ej.pos[2] 100

scoreboard players set $done mt.tmp 0
$execute if score @s mt.sx = @s mt.sx run function mart_area:enforce/to_safe {lx:$(lx),lz:$(lz),lw:$(lw),ld:$(ld)}
$execute if score $done mt.tmp matches 0 run function mart_area:enforce/edge_push {x1:$(x1),z1:$(z1),x2:$(x2),z2:$(z2),lx:$(lx),lz:$(lz),lw:$(lw),ld:$(ld)}

# The new spot may be someone's claimed land: check it at once, without any
# pass rights picked up earlier this tick.
tag @s remove mt.cl_inpass
function mart_claim:api/refresh

# A short slow fall so riders thrown off flying Pokemon land safely.
effect give @s minecraft:slow_falling 3 0 true
playsound minecraft:block.note_block.bass player @s ~ ~ ~ 0.7 0.6
$execute unless score @s mt.amsg > #now mt.tmp run function mart_area:enforce/private_msg {id:$(id)}
