# mart_area:enforce/to_safe
# Uses the saved safe spot if it's in this dimension, within 64 blocks, and
# outside this area's lock box. (Review fix: a pass that runs out while you
# are inside left the "safe" spot inside the area, so you were sent back in.)
# Macro args: lx, lz, lw, ld (lock box of the area being left).

function mart_area:util/dim_code
execute unless score $dc mt.tmp = @s mt.sdim run return 0
scoreboard players operation $dx mt.tmp = @s mt.sx
scoreboard players operation $dx mt.tmp -= $cx mt.tmp
scoreboard players operation $dz mt.tmp = @s mt.sz
scoreboard players operation $dz mt.tmp -= $cz mt.tmp
execute unless score $dx mt.tmp matches -6400..6400 run return 0
execute unless score $dz mt.tmp matches -6400..6400 run return 0

# Block column of the safe spot vs the lock box [lx, lx+lw] x [lz, lz+ld]
scoreboard players operation $sbx mt.tmp = @s mt.sx
scoreboard players operation $sbx mt.tmp /= #100 mt.const
scoreboard players operation $sbz mt.tmp = @s mt.sz
scoreboard players operation $sbz mt.tmp /= #100 mt.const
scoreboard players set $in mt.tmp 1
$scoreboard players set $edge mt.tmp $(lx)
execute if score $sbx mt.tmp < $edge mt.tmp run scoreboard players set $in mt.tmp 0
$scoreboard players add $edge mt.tmp $(lw)
execute if score $sbx mt.tmp > $edge mt.tmp run scoreboard players set $in mt.tmp 0
$scoreboard players set $edge mt.tmp $(lz)
execute if score $sbz mt.tmp < $edge mt.tmp run scoreboard players set $in mt.tmp 0
$scoreboard players add $edge mt.tmp $(ld)
execute if score $sbz mt.tmp > $edge mt.tmp run scoreboard players set $in mt.tmp 0
execute if score $in mt.tmp matches 1 run return 0

data modify storage mart:tmp sp set value {}
execute store result storage mart:tmp sp.x double 0.01 run scoreboard players get @s mt.sx
execute store result storage mart:tmp sp.y double 0.01 run scoreboard players get @s mt.sy
execute store result storage mart:tmp sp.z double 0.01 run scoreboard players get @s mt.sz
function mart_area:enforce/tp_safe with storage mart:tmp sp
scoreboard players set $done mt.tmp 1
