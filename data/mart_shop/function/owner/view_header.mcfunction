# Macro args: id, x, y, z (numbers), dn (fixed string).
$tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Managing shop #$(id)  ","color":"white"},{"nbt":"shop.name","storage":"mart:tmp","color":"yellow"},{"text":"  $(x) $(y) $(z) ($(dn))","color":"dark_gray"}]
