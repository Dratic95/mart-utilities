# mart_tp:request/menu
# Lists everyone else online with a button that sends the request.
# Macro args: type (1 = tpa, 2 = tpahere). Context: as the player.

$scoreboard players set $type mt.tmp $(type)
# Clear stray viewer tags first so only this player gets the list (menu privacy check).
tag @a[tag=mt.viewer] remove mt.viewer
tag @s add mt.viewer

execute if score $type mt.tmp matches 1 run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Who do you want to teleport to?","color":"gray"}]
execute if score $type mt.tmp matches 2 run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Who should teleport to you?","color":"gray"}]
execute as @a[tag=!mt.viewer] run function mart_tp:request/menu_line
execute unless entity @a[tag=!mt.viewer] run tellraw @s ["",{"text":"  Nobody else is online right now.","color":"dark_gray"}]

tag @s remove mt.viewer
