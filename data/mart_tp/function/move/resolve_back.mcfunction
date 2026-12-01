# mart_tp:move/resolve_back
# Destination = @s's saved /back location.

data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.p int 1 run scoreboard players get @s mt.id
function mart_tp:back/load with storage mart:tmp args
execute unless data storage mart:tmp dest.dim run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"There's nowhere to go back to yet. It's saved when you teleport or die.","color":"red"}]

# Review fix: never send a player back into the void they fell into.
execute if data storage mart:tmp dest{unsafe:1b} run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"You died below the world, so there's no safe spot to go back to.","color":"red"}]
execute if data storage mart:tmp dest{unsafe:1b} run data remove storage mart:tmp dest
