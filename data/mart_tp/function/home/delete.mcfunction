# mart_tp:home/delete
# Deletes home $slot (confirmed). Context: as the player.

execute unless score $slot mt.tmp matches 1.. run return run function mart_tp:home/bad_slot
execute if score $slot mt.tmp > #tp.homes mt.cfg run return run function mart_tp:home/bad_slot

data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.p int 1 run scoreboard players get @s mt.id
execute store result storage mart:tmp args.n int 1 run scoreboard players get $slot mt.tmp
scoreboard players set $done mt.tmp 0
execute store result score $done mt.tmp run function mart_tp:home/remove with storage mart:tmp args
execute if score $done mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"That home was already deleted.","color":"gray"}]
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Home ","color":"gray"},{"score":{"name":"$slot","objective":"mt.tmp"},"color":"yellow"},{"text":" deleted.","color":"gray"}]
