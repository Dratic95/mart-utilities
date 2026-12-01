# Macro args: n, s (util/oname).
$tellraw @s ["",{"text":"  ","color":"gray"},{"nbt":"list[{id:$(n)}].name","storage":"mart:players","color":"white"},{"text":"$(s)'s land.","color":"gray"},{"text":" You can: ","color":"gray"},{"nbt":"rt","storage":"mart:tmp","color":"white"}]
