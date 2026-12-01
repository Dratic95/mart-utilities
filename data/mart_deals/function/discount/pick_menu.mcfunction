# mart_deals:discount/pick_menu - who gets the discount?

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_deals:target/load
execute if score $ok mt.tmp matches 0 run return 0
# Clear stray viewer tags first so only this player gets the list (menu privacy check).
tag @a[tag=mt.viewer] remove mt.viewer
tag @s add mt.viewer
tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"Who gets the discount?","color":"gray"}]
execute as @a[tag=!mt.viewer] run function mart_deals:discount/pick_line
tellraw @s ["",{"text":"  "},{"text":"[Enter a player id]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.click set 31700000"},"hoverEvent":{"action":"show_text","contents":"For players who are offline"}}]
tag @s remove mt.viewer
