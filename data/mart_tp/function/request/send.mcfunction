# mart_tp:request/send
# -----------------------------------------------------------------------------
# Validates and stores a teleport request on the target player. A target can
# hold one incoming request; a newer one replaces the older one.
# Input: $target (player id), $type (1 = tpa, 2 = tpahere).
# Context: as/at the requesting player.
# -----------------------------------------------------------------------------

execute if score @s mt.tp_cd > #now mt.tmp run return run function mart_tp:request/cooldown_msg
execute if score @s mt.id = $target mt.tmp run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"You can't send a request to yourself.","color":"red"}]

tag @a[tag=mt.tgt] remove mt.tgt
execute as @a if score @s mt.id = $target mt.tmp run tag @s add mt.tgt
execute unless entity @a[tag=mt.tgt] run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Player #","color":"red"},{"score":{"name":"$target","objective":"mt.tmp"},"color":"red"},{"text":" isn't online.","color":"red"}]

# Store the request on the target and start the sender's cooldown.
# Only the sender carries mt.req (the target's message names @a[tag=mt.req]).
tag @a[tag=mt.req] remove mt.req
tag @s add mt.req
scoreboard players operation $me mt.tmp = @s mt.id
execute as @a[tag=mt.tgt] run function mart_tp:request/store
scoreboard players operation @s mt.tp_sent = $target mt.tmp
scoreboard players operation @s mt.tp_cd = #now mt.tmp
scoreboard players operation @s mt.tp_cd += #tp.cd mt.cfg

tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Request sent to ","color":"gray"},{"selector":"@a[tag=mt.tgt,limit=1]","color":"white"},{"text":". It expires in ","color":"gray"},{"score":{"name":"#tp.timeout_s","objective":"mt.cfg"},"color":"white"},{"text":"s. ","color":"gray"},{"text":"[Cancel]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 500000"},"hoverEvent":{"action":"show_text","contents":"Cancel this request"}}]
execute if score $type mt.tmp matches 1 run tellraw @a[tag=mt.tgt] ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"selector":"@a[tag=mt.req,limit=1]","color":"white"},{"text":" wants to teleport to you. ","color":"gray"},{"text":"[Accept]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 300000"},"hoverEvent":{"action":"show_text","contents":"Let them teleport to you"}},{"text":" "},{"text":"[Deny]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 400000"},"hoverEvent":{"action":"show_text","contents":"Refuse the request"}}]
execute if score $type mt.tmp matches 2 run tellraw @a[tag=mt.tgt] ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"selector":"@a[tag=mt.req,limit=1]","color":"white"},{"text":" wants you to teleport to them. ","color":"gray"},{"text":"[Accept]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 300000"},"hoverEvent":{"action":"show_text","contents":"Teleport to them"}},{"text":" "},{"text":"[Deny]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 400000"},"hoverEvent":{"action":"show_text","contents":"Refuse the request"}}]
execute as @a[tag=mt.tgt] at @s run playsound minecraft:block.note_block.pling player @s ~ ~ ~ 0.6 1.6

tag @a[tag=mt.tgt] remove mt.tgt
tag @s remove mt.req
