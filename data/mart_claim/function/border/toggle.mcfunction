# mart_claim:border/toggle - [Border particles]: switch them off or on for yourself.
execute if entity @s[tag=mt.cl_nobd] run return run function mart_claim:border/toggle_on
tag @s add mt.cl_nobd
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Border particles are off for you. Click again to turn them back on.","color":"gray"}]
