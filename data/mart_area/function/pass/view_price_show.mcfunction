# Macro args: label, unit, code.
$tellraw @s ["",{"text":"  "},{"text":"[Buy $(label) - $(unit) MB]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"},"hoverEvent":{"action":"show_text","contents":"Adds $(label) of access"}}]
