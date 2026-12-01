# mart_tp:home/delete_ask_show
# Macro args: p, n, code.

$execute unless data storage mart_tp:data homes[{p:$(p)}].slots[{n:$(n)}] run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Home $(n) isn't set.","color":"red"}]
$tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Delete home $(n)? ","color":"gray"},{"text":"[Yes, delete it]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"},"hoverEvent":{"action":"show_text","contents":"This can't be undone"}}]
