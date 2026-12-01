# mart_tp:request/accept
# -----------------------------------------------------------------------------
# Accepts the pending request. tpa: the sender travels to @s.
# tpahere: @s travels to the sender. The traveller may get a warmup.
# Context: as/at the player accepting.
# -----------------------------------------------------------------------------

execute unless score @s mt.tp_from matches 1.. run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"You don't have a pending teleport request.","color":"red"}]
execute if score @s mt.tp_until <= #now mt.tmp run return run function mart_tp:request/expire

scoreboard players operation $req mt.tmp = @s mt.tp_from
scoreboard players operation $type mt.tmp = @s mt.tp_type
scoreboard players operation $me mt.tmp = @s mt.id
function mart_tp:request/clear_mine

tag @a[tag=mt.req] remove mt.req
execute as @a if score @s mt.id = $req mt.tmp run tag @s add mt.req
execute unless entity @a[tag=mt.req] run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"That player is no longer online.","color":"red"}]

# The sender no longer has an outgoing request to us.
execute as @a[tag=mt.req] if score @s mt.tp_sent = $me mt.tmp run scoreboard players reset @s mt.tp_sent

tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"You accepted the request from ","color":"gray"},{"selector":"@a[tag=mt.req,limit=1]","color":"white"},{"text":".","color":"gray"}]
tellraw @a[tag=mt.req] ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"selector":"@s","color":"white"},{"text":" accepted your request.","color":"gray"}]

# Work out who moves, then hand over to the shared teleport flow (act 1 =
# travel to the player whose id is in $arg).
tag @s add mt.acceptor
scoreboard players set $act mt.tmp 1
execute if score $type mt.tmp matches 1 run scoreboard players operation $arg mt.tmp = $me mt.tmp
execute if score $type mt.tmp matches 1 as @a[tag=mt.req] at @s run function mart_tp:move/request
execute if score $type mt.tmp matches 2 run scoreboard players operation $arg mt.tmp = $req mt.tmp
execute if score $type mt.tmp matches 2 as @a[tag=mt.acceptor] at @s run function mart_tp:move/request

tag @s remove mt.acceptor
tag @a[tag=mt.req] remove mt.req
