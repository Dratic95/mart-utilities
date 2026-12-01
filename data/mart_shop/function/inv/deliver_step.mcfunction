# Spawns one stack, then recurses while items remain.

scoreboard players operation $c mt.tmp = $hint mt.tmp
execute if score $c mt.tmp > $give mt.tmp run scoreboard players operation $c mt.tmp = $give mt.tmp
summon item ~ ~0.2 ~ {Item:{id:"minecraft:stone",count:1},PickupDelay:0s,Tags:["mt.new"]}
execute as @e[type=item,tag=mt.new,distance=..1,limit=1] run function mart_shop:inv/deliver_fill
scoreboard players operation $give mt.tmp -= $c mt.tmp
execute if score $give mt.tmp matches 1.. run function mart_shop:inv/deliver_step
