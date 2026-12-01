# mart_bank:pay/confirm
# -----------------------------------------------------------------------------
# Sends the confirmed payment. Everything is re-checked here: the stored
# recipient and amount, the payer's balance and the recipient's cap.
# Context: as the payer.
# -----------------------------------------------------------------------------

execute unless score @s mt.ctx_player matches 1.. run return run function mart:util/stale
execute unless score @s mt.ctx_qty matches 1.. run return run function mart:util/stale

scoreboard players operation $from mt.tmp = @s mt.id
scoreboard players operation $to mt.tmp = @s mt.ctx_player
scoreboard players operation $amt mt.tmp = @s mt.ctx_qty
scoreboard players reset @s mt.ctx_player
scoreboard players reset @s mt.ctx_qty
execute if score $from mt.tmp = $to mt.tmp run return run function mart:util/stale

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_bank:api/transfer
execute if score $ok mt.tmp matches 0 if score $why mt.tmp matches 1 run return run tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"You don't have enough Mart Bucks for that.","color":"red"}]
execute if score $ok mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"That player can't hold that much (balance limit reached).","color":"red"}]

# History for both sides
scoreboard players operation $pid mt.tmp = $from mt.tmp
scoreboard players set $kind mt.tmp 2
scoreboard players operation $other mt.tmp = $to mt.tmp
function mart_bank:api/log
scoreboard players operation $pid mt.tmp = $to mt.tmp
scoreboard players set $kind mt.tmp 3
scoreboard players operation $other mt.tmp = $from mt.tmp
function mart_bank:api/log

# Messages (offline recipients hear about it when they next join)
data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.id int 1 run scoreboard players get $to mt.tmp
execute store result storage mart:tmp args.amt int 1 run scoreboard players get $amt mt.tmp
function mart_bank:pay/sent_msg with storage mart:tmp args
scoreboard players set $online mt.tmp 0
execute as @a if score @s mt.id = $to mt.tmp run scoreboard players set $online mt.tmp 1
tag @s add mt.payer
execute as @a if score @s mt.id = $to mt.tmp at @s run function mart_bank:pay/received_msg
tag @s remove mt.payer
scoreboard players operation $pid mt.tmp = $to mt.tmp
execute if score $online mt.tmp matches 0 run function mart_bank:api/offline_income
