# mart_tp:move/resolve_home
# Destination = @s's home slot $arg.

execute unless score $arg mt.tmp matches 1.. run return run function mart_tp:home/bad_slot
execute if score $arg mt.tmp > #tp.homes mt.cfg run return run function mart_tp:home/bad_slot

data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.p int 1 run scoreboard players get @s mt.id
execute store result storage mart:tmp args.n int 1 run scoreboard players get $arg mt.tmp
function mart_tp:home/load with storage mart:tmp args
execute unless data storage mart:tmp dest.dim run function mart_tp:home/not_set with storage mart:tmp args
