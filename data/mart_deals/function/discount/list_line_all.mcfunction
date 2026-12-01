# Macro args: p, what, when, code.
$tellraw @s ["",{"text":"  "},{"nbt":"list[{id:$(p)}].name","storage":"mart:players","color":"white"},{"text":"  $(what), everything  ","color":"green"},{"text":"($(when))  ","color":"dark_gray"},{"text":"[Revoke]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"}}]
