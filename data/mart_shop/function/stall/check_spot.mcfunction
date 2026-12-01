# mart_shop:stall/check_spot
# -----------------------------------------------------------------------------
# Can a stall go at the execution position? It needs two free blocks, no
# other stall right next to it, and it may not sit inside someone else's
# restricted area or on land where @s has no build rights. Prints the reason and returns 0 when it can't.
# Context: as the player, positioned at the centre of the target block.
# -----------------------------------------------------------------------------

execute unless block ~ ~ ~ #minecraft:replaceable run return run function mart_shop:stall/spot_blocked
execute unless block ~ ~1 ~ #minecraft:replaceable run return run function mart_shop:stall/spot_blocked
execute if entity @e[type=interaction,tag=mt.hitbox,distance=..1.5] run return run function mart_shop:stall/spot_crowded

function mart_shop:stall/probe_pos
data modify storage mart:tmp dest set value {}
data modify storage mart:tmp dest.dim set from entity @s Dimension
execute store result storage mart:tmp dest.bx int 1 run scoreboard players get $px mt.tmp
execute store result storage mart:tmp dest.bz int 1 run scoreboard players get $pz mt.tmp
scoreboard players set $foreign mt.tmp 0
execute if score #on.area mt.cfg matches 1 store result score $foreign mt.tmp run function mart_area:api/foreign_dest
execute if score $foreign mt.tmp matches 1 run return run function mart_shop:stall/spot_foreign
execute if score #on.claim mt.cfg matches 1 unless function mart_claim:api/can_build_dest run return run function mart_shop:stall/spot_claimed
return 1
