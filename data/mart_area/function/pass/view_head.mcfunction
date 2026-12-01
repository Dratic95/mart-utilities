# Macro args: id, owner.
$tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Area #$(id)","color":"white"},{"text":" owned by ","color":"gray"},{"nbt":"list[{id:$(owner)}].name","storage":"mart:players","color":"white"}]
