# Macro args: n, s.
$tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Rules for all land of ","color":"white"},{"nbt":"list[{id:$(n)}].name","storage":"mart:players","color":"white"},{"text":"$(s)","color":"white"},{"text":" (moderating)","color":"gold"}]
