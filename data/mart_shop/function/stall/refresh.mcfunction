# mart_shop:stall/refresh
# Shows the first listed item on the stall (a chest when empty) and the label
# (owner, shop name). Only loaded stalls can be updated; others refresh the
# next time someone uses them.
# Input: mart:tmp shop.

execute store result score $sid mt.tmp run data get storage mart:tmp shop.id
data modify storage mart:tmp rf set value {id:"minecraft:chest",count:1}
execute if data storage mart:tmp shop.listings[0] run data modify storage mart:tmp rf set from storage mart:tmp shop.listings[0].item
execute as @e[type=item_display,tag=mt.stall_item] if score @s mt.sid = $sid mt.tmp run data modify entity @s item set from storage mart:tmp rf
function mart_shop:stall/label_args
execute as @e[type=text_display,tag=mt.stall_label] if score @s mt.sid = $sid mt.tmp run function mart_shop:stall/label_set
