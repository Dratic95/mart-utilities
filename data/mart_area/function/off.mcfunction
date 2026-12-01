# mart_area:off
# Module switched off: stop enforcing and give everyone their reach back.

data modify storage mart_area:data hot set value []
scoreboard players set #hot mt.tmp 0
tag @a[tag=mt.near] remove mt.near
execute as @a[tag=mt.locked] run function mart_area:lock/release
