# Macro args: n, s.
$tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"That chunk belongs to ","color":"red"},{"nbt":"list[{id:$(n)}].name","storage":"mart:players","color":"white"},{"text":"$(s).","color":"red"}]
