# mart_tp:move/resolve_spawn
# Destination = the server spawn (mart_tp:data spawn, set by an admin).

data modify storage mart:tmp dest set from storage mart_tp:data spawn
execute unless data storage mart:tmp dest.dim run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Spawn hasn't been set up yet. Ask an admin to stand on it and run /function mart_tp:spawn/set","color":"red"}]
