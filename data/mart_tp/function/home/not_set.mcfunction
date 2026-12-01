# mart_tp:home/not_set
# Macro args: n (slot), with a button to save it here.

$tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Home $(n) isn't set. ","color":"red"},{"text":"[Set it here]","color":"green","clickEvent":{"action":"run_command","value":"/trigger sethome set $(n)"},"hoverEvent":{"action":"show_text","contents":"Save your current spot as home $(n)"}}]
