
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_deals:target/load
execute if score $ok mt.tmp matches 0 run return 0
execute unless score @s mt.w_p matches 1.. run return run function mart:util/stale
scoreboard players set @s mt.await 314
tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"Percent off (1-100)? Type ","color":"gray"},{"text":"/trigger amount set <percent>","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger amount set "}}]
