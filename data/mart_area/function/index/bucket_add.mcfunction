# mart_area:index/bucket_add
# Files index entry mart:tmp ie under each 512-block region its near box
# touches (padded 2 blocks for the player's hitbox), as ib[{k:"<c>.<rx>.<rz>",e}]
# with c = o / n / e for the vanilla dimensions. Entries in other dimensions
# go under k:"*", which is checked whenever someone is in such a dimension.
# Input: $gx $gz $gw $gd (the near box, from index/add).

execute unless data storage mart:tmp ie{dim:"minecraft:overworld"} unless data storage mart:tmp ie{dim:"minecraft:the_nether"} unless data storage mart:tmp ie{dim:"minecraft:the_end"} run return run function mart_area:index/bucket_put {c:"*",x:"",z:""}
data modify storage mart:tmp bk set value {c:"o"}
execute if data storage mart:tmp ie{dim:"minecraft:the_nether"} run data modify storage mart:tmp bk.c set value "n"
execute if data storage mart:tmp ie{dim:"minecraft:the_end"} run data modify storage mart:tmp bk.c set value "e"
scoreboard players operation $bx0 mt.tmp = $gx mt.tmp
scoreboard players remove $bx0 mt.tmp 2
scoreboard players operation $bx0 mt.tmp /= #512 mt.const
scoreboard players operation $bx1 mt.tmp = $gx mt.tmp
scoreboard players operation $bx1 mt.tmp += $gw mt.tmp
scoreboard players add $bx1 mt.tmp 3
scoreboard players operation $bx1 mt.tmp /= #512 mt.const
scoreboard players operation $bz0 mt.tmp = $gz mt.tmp
scoreboard players remove $bz0 mt.tmp 2
scoreboard players operation $bz0 mt.tmp /= #512 mt.const
scoreboard players operation $bz1 mt.tmp = $gz mt.tmp
scoreboard players operation $bz1 mt.tmp += $gd mt.tmp
scoreboard players add $bz1 mt.tmp 3
scoreboard players operation $bz1 mt.tmp /= #512 mt.const
scoreboard players operation $brx mt.tmp = $bx0 mt.tmp
function mart_area:index/bucket_x
data remove storage mart:tmp bk
