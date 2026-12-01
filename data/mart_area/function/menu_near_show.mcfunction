# Macro args: id, owner, code (numbers).
$tellraw @s ["",{"text":"  Near you: area #$(id) of ","color":"gray"},{"nbt":"list[{id:$(owner)}].name","storage":"mart:players","color":"white"},{"text":"  "},{"text":"[Pass info]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"}}]
