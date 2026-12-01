# Input: $got (added), $stock (new total).
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Added ","color":"gray"},{"score":{"name":"$got","objective":"mt.tmp"},"color":"white"},{"text":" to stock. Now in stock: ","color":"gray"},{"score":{"name":"$stock","objective":"mt.tmp"},"color":"white"},{"text":".","color":"gray"}]
