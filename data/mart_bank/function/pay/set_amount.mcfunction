# mart_bank:pay/set_amount
# Stores the amount and asks for confirmation. Input: $amt.
# Context: as the payer.

execute unless score @s mt.ctx_player matches 1.. run return run function mart:util/stale
execute unless score $amt mt.tmp matches 1.. run return run tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"The amount must be at least 1 MB.","color":"red"}]
scoreboard players operation @s mt.ctx_qty = $amt mt.tmp

data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.id int 1 run scoreboard players get @s mt.ctx_player
execute store result storage mart:tmp args.amt int 1 run scoreboard players get $amt mt.tmp
function mart_bank:pay/confirm_prompt with storage mart:tmp args
