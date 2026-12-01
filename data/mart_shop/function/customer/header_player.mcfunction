# Macro args: id, owner (numbers). The name comes from the registry.
$tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"nbt":"list[{id:$(owner)}].name","storage":"mart:players","color":"gold"},{"text":"'s shop","color":"gold"},{"text":"  "},{"nbt":"shop.name","storage":"mart:tmp","color":"yellow"},{"text":"  #$(id)","color":"dark_gray"}]
