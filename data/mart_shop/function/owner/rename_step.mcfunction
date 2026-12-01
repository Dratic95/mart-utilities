# mart_shop:owner/rename_step
# Checks the first character of mart:tmp nm.r, then recurses on the rest.
# Returns 1 when no character is a double quote, backslash or section sign.

data modify storage mart:tmp nm.c set string storage mart:tmp nm.r 0 1
data modify storage mart:tmp nm.q set value '"'
execute store success score $diff mt.tmp run data modify storage mart:tmp nm.q set from storage mart:tmp nm.c
execute if score $diff mt.tmp matches 0 run return 0
data modify storage mart:tmp nm.q set value "\\"
execute store success score $diff mt.tmp run data modify storage mart:tmp nm.q set from storage mart:tmp nm.c
execute if score $diff mt.tmp matches 0 run return 0
data modify storage mart:tmp nm.q set value "§"
execute store success score $diff mt.tmp run data modify storage mart:tmp nm.q set from storage mart:tmp nm.c
execute if score $diff mt.tmp matches 0 run return 0
scoreboard players add $i mt.tmp 1
execute if score $i mt.tmp >= $len mt.tmp run return 1
data modify storage mart:tmp nm.r set string storage mart:tmp nm.r 1
return run function mart_shop:owner/rename_step
