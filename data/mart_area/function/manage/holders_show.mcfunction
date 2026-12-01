# Macro args: p (number), when (built by this pack).
$tellraw @s ["",{"text":"  "},{"nbt":"list[{id:$(p)}].name","storage":"mart:players","color":"white"},{"text":"  $(when)","color":"gray"}]
