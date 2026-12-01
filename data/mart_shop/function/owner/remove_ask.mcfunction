# mart_shop:owner/remove_ask - confirm before removing a listing.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:owner/load_listing
execute if score $ok mt.tmp matches 0 run return 0
execute if data storage mart:tmp shop{admin:0b} unless data storage mart:tmp lst{stock:0} run return run function mart_shop:owner/has_stock
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Remove this item from the shop? ","color":"gray"},{"text":"[Yes, remove it]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 22100000"}}]
