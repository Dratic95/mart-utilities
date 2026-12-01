# Recount finished: store it, stamp it, show it to everyone who asked.
data modify storage mart_bank:data top set from storage mart_bank:data topb.top
data remove storage mart_bank:data topb
scoreboard players operation $until mt.tmp = #now mt.tmp
scoreboard players operation $until mt.tmp += #bank.top mt.cfg
execute store result storage mart_bank:data top_until int 1 run scoreboard players get $until mt.tmp
execute as @a[tag=mt.bt_wait] run function mart_bank:top/show_now
tag @a[tag=mt.bt_wait] remove mt.bt_wait
