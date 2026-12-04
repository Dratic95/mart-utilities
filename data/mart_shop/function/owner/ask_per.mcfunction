# mart_shop:owner/ask_per
# [Set amount]: waits for how many items one purchase gives (await 228).
# Context: as the player.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:owner/load_listing
execute if score $ok mt.tmp matches 0 run return 0
scoreboard players set @s mt.await 228
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"How many items should one purchase give for the price? Type ","color":"gray"},{"text":"/trigger amount set <number>","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger amount set "},"hoverEvent":{"action":"show_text","contents":"Click to start typing"}},{"text":" (1 to ","color":"gray"},{"score":{"name":"#shop.stock","objective":"mt.cfg"},"color":"white"},{"text":"). The price stays the same, so change it too if needed.","color":"gray"}]
