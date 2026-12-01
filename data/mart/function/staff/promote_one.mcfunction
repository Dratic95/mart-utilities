# Context: as the player being promoted; the moderator is tagged mt.promoter.
tag @s add mt.mod
scoreboard players set $sfound mt.tmp 1
tellraw @a[tag=mt.mod] ["",{"nbt":"prefix.staff","storage":"mart:const","interpret":true},{"selector":"@a[tag=mt.promoter,limit=1]","color":"white"},{"text":" made ","color":"gray"},{"selector":"@s","color":"white"},{"text":" a moderator.","color":"gray"}]
tellraw @s ["",{"nbt":"prefix.staff","storage":"mart:const","interpret":true},{"text":"You are a moderator now. Open your tools from ","color":"green"},{"text":"/trigger mart","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mart"}},{"text":".","color":"green"}]
