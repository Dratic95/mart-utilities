# mart_tp:home/delete_ask
# Asks before deleting home $slot. Context: as the player.

execute unless score $slot mt.tmp matches 1.. run return run function mart_tp:home/bad_slot
execute if score $slot mt.tmp > #tp.homes mt.cfg run return run function mart_tp:home/bad_slot

data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.p int 1 run scoreboard players get @s mt.id
execute store result storage mart:tmp args.n int 1 run scoreboard players get $slot mt.tmp
scoreboard players operation $c mt.tmp = $slot mt.tmp
scoreboard players add $c mt.tmp 900000
execute store result storage mart:tmp args.code int 1 run scoreboard players get $c mt.tmp
function mart_tp:home/delete_ask_show with storage mart:tmp args
