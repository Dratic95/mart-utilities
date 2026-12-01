# mart_shop:owner/ask_sell_price
# /trigger shopsell without a price: ask for it with /trigger amount.

execute unless data entity @s SelectedItem run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Hold the item you want to sell in your main hand first.","color":"red"}]
scoreboard players set @s mt.await 230
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Price per item in MB? Type ","color":"gray"},{"text":"/trigger amount set <price>","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger amount set "},"hoverEvent":{"action":"show_text","contents":"Click to start typing"}}]
