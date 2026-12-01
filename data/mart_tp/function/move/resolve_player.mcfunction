# mart_tp:move/resolve_player
# Destination = online player #$arg. Fills mart:tmp dest.{dim,bx,bz}.

tag @a[tag=mt.dst] remove mt.dst
execute as @a if score @s mt.id = $arg mt.tmp run tag @s add mt.dst
execute unless entity @a[tag=mt.dst] run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"That player is no longer online.","color":"red"}]
execute as @a[tag=mt.dst,limit=1] run function mart_tp:move/read_player_pos
tag @a[tag=mt.dst] remove mt.dst
