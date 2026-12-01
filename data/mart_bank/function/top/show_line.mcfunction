# Macro args: r, id, b (numbers only).
$tellraw @s ["",{"text":"  $(r). ","color":"gold"},{"nbt":"list[{id:$(id)}].name","storage":"mart:players","color":"white"},{"text":"  $(b) MB","color":"yellow"}]
