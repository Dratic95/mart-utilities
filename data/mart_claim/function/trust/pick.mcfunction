# mart_claim:trust/pick
# $arg 0: list online players to trust. $arg = a player id: trust them.

execute if score $arg mt.tmp matches 1.. run return run function mart_claim:trust/add
execute unless function mart_claim:trust/allowed run return 0
# Clear stray viewer tags first so only this player gets the list (menu privacy check).
tag @a[tag=mt.viewer] remove mt.viewer
tag @s add mt.viewer
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Who do you want to trust?","color":"gray"}]
execute as @a[tag=!mt.viewer] run function mart_claim:trust/pick_line
execute unless entity @a[tag=!mt.viewer] run tellraw @s ["",{"text":"  Nobody else is online right now.","color":"dark_gray"}]
tag @s remove mt.viewer
