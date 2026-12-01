# mart_tp:request/deny
# Refuses the pending request and tells the sender if they're online.
# Context: as the player denying.

execute unless score @s mt.tp_from matches 1.. run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"You don't have a pending teleport request.","color":"red"}]

scoreboard players operation $req mt.tmp = @s mt.tp_from
scoreboard players operation $me mt.tmp = @s mt.id
function mart_tp:request/clear_mine

tag @a[tag=mt.req] remove mt.req
execute as @a if score @s mt.id = $req mt.tmp if score @s mt.tp_sent = $me mt.tmp run tag @s add mt.req
scoreboard players reset @a[tag=mt.req] mt.tp_sent
tellraw @a[tag=mt.req] ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"selector":"@s","color":"white"},{"text":" denied your teleport request.","color":"red"}]
tag @a[tag=mt.req] remove mt.req

tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Request denied.","color":"gray"}]
