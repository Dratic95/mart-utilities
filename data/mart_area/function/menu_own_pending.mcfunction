# Macro args: id, x1, z1, x2, z2, code (numbers), dn (fixed string).
$tellraw @s ["",{"text":"  Area #$(id)  ","color":"light_purple"},{"text":"$(x1), $(z1) to $(x2), $(z2) ($(dn))  waiting for review  ","color":"gray"},{"text":"[Cancel request]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"}}]
