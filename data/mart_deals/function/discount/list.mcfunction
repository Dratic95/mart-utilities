# mart_deals:discount/list - every discount on the current shop/area.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_deals:target/load
execute if score $ok mt.tmp matches 0 run return 0
tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"Personal discounts","color":"white"}]
data modify storage mart:tmp dlist set from storage mart:tmp tg.deals
execute unless data storage mart:tmp dlist[0] run tellraw @s ["",{"text":"  None yet.","color":"dark_gray"}]
execute if data storage mart:tmp dlist[0] run function mart_deals:discount/list_step
data remove storage mart:tmp dlist
scoreboard players set $c mt.tmp 30000000
scoreboard players operation $c mt.tmp += @s mt.w_kind
data modify storage mart:tmp dm set value {}
execute store result storage mart:tmp dm.back int 1 run scoreboard players get $c mt.tmp
function mart_deals:discount/list_footer with storage mart:tmp dm
