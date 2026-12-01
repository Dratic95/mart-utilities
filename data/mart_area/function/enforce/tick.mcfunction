# mart_area:enforce/tick
# -----------------------------------------------------------------------------
# Every tick, but only while some area is "hot" (#hot >= 1):
#   1. for each hot area, players near it get the exact box tests
#   2. safe spots are saved every 10 ticks for players outside lock strips
#   3. interaction locks are applied/released when that changes
# -----------------------------------------------------------------------------

data modify storage mart:tmp hl set from storage mart_area:data hot
execute if data storage mart:tmp hl[0] run function mart_area:enforce/step
data remove storage mart:tmp hl

scoreboard players add #safe_t mt.tmp 1
execute if score #safe_t mt.tmp matches 10.. run function mart_area:enforce/save_all

execute as @a[tag=mt.lock_now,tag=!mt.locked] run function mart_area:lock/apply
execute as @a[tag=mt.locked,tag=!mt.lock_now] run function mart_area:lock/release
tag @a[tag=mt.lock_now] remove mt.lock_now
