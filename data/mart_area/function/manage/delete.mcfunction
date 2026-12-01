
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:manage/load_owned
execute if score $ok mt.tmp matches 0 run return 0
function mart_area:util/delete_record
scoreboard players reset @s mt.ctx_area
tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Area deleted.","color":"gray"}]
