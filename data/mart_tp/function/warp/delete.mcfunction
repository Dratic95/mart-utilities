# mart_tp:warp/delete
# ADMIN (needs op): /function mart_tp:warp/delete {name:"spawn"}

$execute unless data storage mart_tp:data warps[{name:"$(name)"}] run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"No warp has that name.","color":"red"}]
$data remove storage mart_tp:data warps[{name:"$(name)"}]
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Warp deleted.","color":"gray"}]
