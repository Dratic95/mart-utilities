# mart_shop:owner/ask_price - waits for the new price.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:owner/load_listing
execute if score $ok mt.tmp matches 0 run return 0
scoreboard players set @s mt.await 208
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"New price for ","color":"gray"},{"nbt":"lst.per","storage":"mart:tmp","color":"white"},{"text":" item(s)? Type ","color":"gray"},{"text":"/trigger amount set <price>","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger amount set "},"hoverEvent":{"action":"show_text","contents":"Click to start typing"}}]
