
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_deals:target/load
execute if score $ok mt.tmp matches 0 run return 0
scoreboard players set @s mt.await 303
tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"How many MB off? Type ","color":"gray"},{"text":"/trigger amount set <number>","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger amount set "}}]
