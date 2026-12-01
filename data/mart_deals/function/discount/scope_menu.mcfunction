# Shops only: the whole shop or one item.

tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"Which items? ","color":"gray"},{"text":"[Everything in this shop]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set 31200000"}}]
data modify storage mart:tmp pg set from storage mart:tmp tg.listings
execute if data storage mart:tmp pg[0] run function mart_deals:discount/scope_step
data remove storage mart:tmp pg
