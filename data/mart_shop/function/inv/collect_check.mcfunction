# Takes from cl[0] if it matches the template.

data modify storage mart:tmp cmp set from storage mart:tmp cl[0]
data remove storage mart:tmp cmp.Slot
data remove storage mart:tmp cmp.count
execute store success score $diff mt.tmp run data modify storage mart:tmp cmp set from storage mart:tmp tpl
execute if score $diff mt.tmp matches 1 run return 0

execute store result score $c mt.tmp run data get storage mart:tmp cl[0].count
execute if score $c mt.tmp > $seen mt.tmp run scoreboard players operation $seen mt.tmp = $c mt.tmp
scoreboard players operation $take mt.tmp = $max mt.tmp
scoreboard players operation $take mt.tmp -= $got mt.tmp
execute if score $take mt.tmp > $c mt.tmp run scoreboard players operation $take mt.tmp = $c mt.tmp

data modify storage mart:tmp cs set value {}
execute store result storage mart:tmp cs.s int 1 run scoreboard players get $s mt.tmp
scoreboard players operation $rest mt.tmp = $c mt.tmp
scoreboard players operation $rest mt.tmp -= $take mt.tmp
execute store result storage mart:tmp cs.rest int 1 run scoreboard players get $rest mt.tmp
execute if score $rest mt.tmp matches 0 run function mart_shop:inv/clear_slot with storage mart:tmp cs
execute if score $rest mt.tmp matches 1.. run function mart_shop:inv/shrink_slot with storage mart:tmp cs
scoreboard players operation $got mt.tmp += $take mt.tmp
