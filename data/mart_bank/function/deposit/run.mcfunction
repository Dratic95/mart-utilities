# mart_bank:deposit/run
# -----------------------------------------------------------------------------
# Shared deposit logic. Counts first, checks the balance cap, then removes
# items and credits exactly what clear reports as removed, so the credit
# can never be higher than the diamonds taken.
# Input: $n (0 = all), $per (MB per item), mart:tmp dp.{item,kind,k?}
# (k = history kind; missing means 1: diamonds and blocks. 12 = netherite
# ingots and blocks).
# Context: as the player.
# -----------------------------------------------------------------------------

execute unless score $n mt.tmp matches 0.. run return run function mart:util/stale
execute store result score $have mt.tmp run function mart_bank:deposit/count with storage mart:tmp dp
execute if score $have mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"You don't have any ","color":"red"},{"nbt":"dp.kind","storage":"mart:tmp","color":"red"},{"text":" in your inventory.","color":"red"}]
execute if score $n mt.tmp matches 0 run scoreboard players operation $n mt.tmp = $have mt.tmp
execute if score $n mt.tmp > $have mt.tmp run return run tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"You only have ","color":"red"},{"score":{"name":"$have","objective":"mt.tmp"},"color":"white"},{"text":" ","color":"red"},{"nbt":"dp.kind","storage":"mart:tmp","color":"red"},{"text":".","color":"red"}]

# Value check before anything is removed (a full inventory of items, x <= 10000
# MB each, stays far below the score limit).
scoreboard players operation $amt mt.tmp = $n mt.tmp
scoreboard players operation $amt mt.tmp *= $per mt.tmp
function mart_bank:api/self_balance
scoreboard players operation $room mt.tmp = #bank.max mt.cfg
scoreboard players operation $room mt.tmp -= $bal mt.tmp
execute if score $amt mt.tmp > $room mt.tmp run return run tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"That would take you over the balance limit of ","color":"red"},{"score":{"name":"#bank.max","objective":"mt.cfg"},"color":"white"},{"text":" MB.","color":"red"}]

# Remove the items and credit what was actually removed.
execute store result storage mart:tmp dp.n int 1 run scoreboard players get $n mt.tmp
scoreboard players set $got mt.tmp 0
execute store result score $got mt.tmp run function mart_bank:deposit/take with storage mart:tmp dp
scoreboard players operation $amt mt.tmp = $got mt.tmp
scoreboard players operation $amt mt.tmp *= $per mt.tmp
execute if score $amt mt.tmp matches ..0 run return 0

scoreboard players operation $pid mt.tmp = @s mt.id
function mart_bank:api/credit
scoreboard players set $kind mt.tmp 1
execute if data storage mart:tmp dp.k store result score $kind mt.tmp run data get storage mart:tmp dp.k
scoreboard players set $other mt.tmp 0
function mart_bank:api/log

function mart_bank:api/self_balance
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.6 1.2
tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"Deposited ","color":"gray"},{"score":{"name":"$got","objective":"mt.tmp"},"color":"aqua"},{"text":" ","color":"gray"},{"nbt":"dp.kind","storage":"mart:tmp","color":"gray"},{"text":" for ","color":"gray"},{"score":{"name":"$amt","objective":"mt.tmp"},"color":"yellow"},{"text":" MB. New balance: ","color":"gray"},{"score":{"name":"$bal","objective":"mt.tmp"},"color":"yellow"},{"text":" MB.","color":"gray"}]
