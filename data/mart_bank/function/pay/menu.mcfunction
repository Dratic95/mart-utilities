# mart_bank:pay/menu
# Lists online players to pay. Context: as the payer.

# Clear stray viewer tags first so only this player gets the list (menu privacy check).
tag @a[tag=mt.viewer] remove mt.viewer
tag @s add mt.viewer
tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"Who do you want to pay?","color":"gray"}]
execute as @a[tag=!mt.viewer] run function mart_bank:pay/menu_line
execute unless entity @a[tag=!mt.viewer] run tellraw @s ["",{"text":"  Nobody else is online. You can still pay anyone with ","color":"dark_gray"},{"text":"/trigger pay set <id>","color":"gray"}]
tag @s remove mt.viewer
