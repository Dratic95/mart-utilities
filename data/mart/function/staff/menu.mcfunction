# mart:staff/menu - tools for moderators.
tellraw @s ["",{"nbt":"prefix.staff","storage":"mart:const","interpret":true},{"text":"Staff tools","color":"white"}]
tellraw @s ["",{"text":"  "},{"text":"[Make someone a moderator]","color":"gold","clickEvent":{"action":"run_command","value":"/trigger mt.click set 80100000"},"hoverEvent":{"action":"show_text","contents":"Gives an online player the mt.mod tag"}},{"text":" "},{"text":"[Area review queue]","color":"light_purple","clickEvent":{"action":"run_command","value":"/trigger mt.click set 50000000"}}]
tellraw @s ["",{"text":"  To take moderator away, an op runs /tag <name> remove mt.mod","color":"dark_gray"}]
