# Macro args: id, amt (numbers only).
$tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"You paid ","color":"gray"},{"text":"$(amt) MB","color":"yellow"},{"text":" to ","color":"gray"},{"nbt":"list[{id:$(id)}].name","storage":"mart:players","color":"white"},{"text":".","color":"gray"}]
