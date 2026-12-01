# Macro args: n, s.
$tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"That chunk touches ","color":"red"},{"nbt":"list[{id:$(n)}].name","storage":"mart:players","color":"white"},{"text":"$(s)'s land. Ask them to trust you first (any rights will do).","color":"red"}]
