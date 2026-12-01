# mart:player/welcome
# First-join greeting. Context: as the player.

tellraw @s ["",{"nbt":"prefix.mart","storage":"mart:const","interpret":true},{"text":"Welcome! Type ","color":"gray"},{"text":"/trigger mart","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mart"},"hoverEvent":{"action":"show_text","contents":"Open the main menu"}},{"text":" or click it to see everything you can do.","color":"gray"}]
