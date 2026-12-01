# Macro args: id.
$tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"nbt":"list[{id:$(id)}].name","storage":"mart:players","color":"white"},{"text":" now has ","color":"gray"},{"score":{"name":"$bal","objective":"mt.tmp"},"color":"yellow"},{"text":" MB.","color":"gray"}]
