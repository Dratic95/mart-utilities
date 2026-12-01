# Macro args: code.
$tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Your pass runs out in about a minute. ","color":"yellow"},{"text":"[Renew]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"}}]
