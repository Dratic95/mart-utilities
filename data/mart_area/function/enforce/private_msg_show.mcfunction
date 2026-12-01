# Macro args: id, code (numbers).
$tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"This is a private area. ","color":"red"},{"text":"[Buy a pass]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"},"hoverEvent":{"action":"show_text","contents":"See the prices for area #$(id)"}}]
