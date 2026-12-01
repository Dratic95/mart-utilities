# mart_bank:history/show
# Lists @s's transactions, newest first. Context: as the player.

data modify storage mart:tmp hs set value {log:[]}
data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.p int 1 run scoreboard players get @s mt.id
function mart_bank:history/load with storage mart:tmp args
execute unless data storage mart:tmp hs.log[0] run return run tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"No transactions yet.","color":"gray"}]
tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"Recent transactions (newest first)","color":"white"}]
# At most history_size rows, even if an older log is longer (stress fix).
scoreboard players operation $hn mt.tmp = #bank.hist mt.cfg
function mart_bank:history/step
data remove storage mart:tmp hs
