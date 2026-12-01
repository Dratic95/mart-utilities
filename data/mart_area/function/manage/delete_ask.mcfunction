
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:manage/load_owned
execute if score $ok mt.tmp matches 0 run return 0
tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Delete this area for good? Running passes end too. ","color":"gray"},{"text":"[Yes, delete it]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 40800000"}}]
