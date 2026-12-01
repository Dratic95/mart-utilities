# Checks cl[0], drops it, and recurses until done.

execute if score $got mt.tmp >= $max mt.tmp run return 0
execute store result score $s mt.tmp run data get storage mart:tmp cl[0].Slot
execute if score $s mt.tmp matches 0..35 run function mart_shop:inv/collect_check
data remove storage mart:tmp cl[0]
execute if data storage mart:tmp cl[0] run function mart_shop:inv/collect_step
