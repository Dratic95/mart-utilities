# Macro args: p, what, when, scope, code.
$tellraw @s ["",{"text":"  "},{"nbt":"list[{id:$(p)}].name","storage":"mart:players","color":"white"},{"text":"  $(what), item slot $(scope)  ","color":"green"},{"text":"($(when))  ","color":"dark_gray"},{"text":"[Revoke]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"}}]
