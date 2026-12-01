# mart_tp:move/resolve_warp
# Destination = warp #$arg.

data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.id int 1 run scoreboard players get $arg mt.tmp
function mart_tp:warp/load with storage mart:tmp args
execute unless data storage mart:tmp dest.dim run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"That warp doesn't exist. ","color":"red"},{"text":"[Warp list]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger warps"},"hoverEvent":{"action":"show_text","contents":"Show all warps"}}]
