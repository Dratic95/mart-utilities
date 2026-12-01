# Macro args: id, x1, z1, x2, z2, code, dn.
$tellraw @s ["",{"text":"  Area #$(id)  ","color":"light_purple"},{"text":"$(x1), $(z1) to $(x2), $(z2) ($(dn))  ","color":"gray"},{"text":"[Manage]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"}}]
