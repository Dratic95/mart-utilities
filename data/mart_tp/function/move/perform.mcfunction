# mart_tp:move/perform
# Does the actual teleport for $act/$arg (destination already resolved) and
# confirms it in chat. The spot being left becomes the /back location.
# Context: as/at the travelling player.

execute if score $act mt.tmp matches 4 run return run function mart_tp:rtp/run

# Riding a Pokemon/horse/boat would drag the mount along or fail: hop off first.
ride @s dismount
function mart_tp:back/save_here

execute if score $act mt.tmp matches 1 as @a if score @s mt.id = $arg mt.tmp run tag @s add mt.dst
execute if score $act mt.tmp matches 1 at @a[tag=mt.dst,limit=1] run tp @s ~ ~ ~
execute if score $act mt.tmp matches 2..3 run function mart_tp:move/to_pos with storage mart:tmp dest
execute if score $act mt.tmp matches 5..6 run function mart_tp:move/to_pos with storage mart:tmp dest

execute at @s run function mart_tp:move/effects

# Review fix, loop 1: arrivals used to be silent apart from the sound.
execute if score $act mt.tmp matches 1 run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Teleported to ","color":"gray"},{"selector":"@a[tag=mt.dst,limit=1]","color":"white"},{"text":".","color":"gray"}]
execute if score $act mt.tmp matches 2 run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Welcome home (home ","color":"gray"},{"score":{"name":"$arg","objective":"mt.tmp"},"color":"yellow"},{"text":").","color":"gray"}]
execute if score $act mt.tmp matches 3 run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Warped to ","color":"gray"},{"nbt":"dest.name","storage":"mart:tmp","color":"white"},{"text":".","color":"gray"}]
execute if score $act mt.tmp matches 5 run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Back where you were. Use it again to return.","color":"gray"}]
execute if score $act mt.tmp matches 6 run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Welcome to spawn.","color":"gray"}]
tag @a[tag=mt.dst] remove mt.dst

# Land claims: check the new spot at once, not on the next second.
function mart_claim:api/refresh
