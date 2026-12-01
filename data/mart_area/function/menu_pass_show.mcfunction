# Macro args: id, code (numbers), when (built by this pack).
$tellraw @s ["",{"text":"  Pass for area #$(id): ","color":"green"},{"text":"$(when)  ","color":"gray"},{"text":"[Extend]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"}}]
