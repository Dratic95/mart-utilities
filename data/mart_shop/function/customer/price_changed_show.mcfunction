# Macro args: code (click code that reopens the listing).
$tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"The price changed since you opened this item, so nothing was bought or sold. ","color":"red"},{"text":"[See the new price]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"}}]
