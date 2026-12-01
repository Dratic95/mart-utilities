# Every 10 ticks: remember where near players stand while they are outside
# every lock strip (so it's always a spot they're allowed to be).

scoreboard players set #safe_t mt.tmp 0
execute as @a[tag=mt.near,tag=!mt.lock_now,tag=!mt.bypass] at @s run function mart_area:enforce/save_safe
