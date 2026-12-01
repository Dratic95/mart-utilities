# mart_tp:warp/menu_line
# Macro args: id, code (numbers only). The name is rendered from storage.

$tellraw @s ["",{"text":"  > ","color":"dark_gray"},{"nbt":"warps[{id:$(id)}].name","storage":"mart_tp:data","color":"white"},{"text":"  #$(id) ","color":"dark_gray"},{"nbt":"warps[{id:$(id)}].dn","storage":"mart_tp:data","color":"gray"},{"text":"  "},{"text":"[Go]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"},"hoverEvent":{"action":"show_text","contents":"Teleport to this warp"}}]
