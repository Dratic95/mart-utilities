# mart_bank:pay/pick
# Chooses who to pay. Any registered player can be paid, online or not.
# Input: $target (player id). Context: as the payer.

execute if score @s mt.id = $target mt.tmp run return run tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"You can't pay yourself.","color":"red"}]
data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.id int 1 run scoreboard players get $target mt.tmp
scoreboard players set $exists mt.tmp 0
execute store result score $exists mt.tmp run function mart:util/player_exists with storage mart:tmp args
execute if score $exists mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"There's no player #","color":"red"},{"score":{"name":"$target","objective":"mt.tmp"},"color":"red"},{"text":".","color":"red"}]

scoreboard players operation @s mt.ctx_player = $target mt.tmp
scoreboard players reset @s mt.ctx_qty
function mart_bank:pay/amount_menu with storage mart:tmp args
