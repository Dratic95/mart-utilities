# mart_shop:owner/close_ask - confirm before closing a shop.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load_ctx_managed
execute if score $ok mt.tmp matches 0 run return 0
execute if data storage mart:tmp shop{admin:0b} if function mart_shop:owner/any_stock run return run function mart_shop:owner/has_stock
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Close this shop for good? Its discounts go with it. ","color":"gray"},{"text":"[Yes, close it]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 21100000"}}]
