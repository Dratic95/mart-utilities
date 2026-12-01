# Macro args: code (click code that reopens the pass view).
$tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"That pass costs more than when you looked, so nothing was charged. ","color":"red"},{"text":"[See the new prices]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"}}]
