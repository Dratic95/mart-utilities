# mart_bank:admin/lookup
# Macro args: player (name, op-supplied). Output: $pid (0 if unknown).

scoreboard players set $pid mt.tmp 0
# An online player with that name is always the right record (stress fix).
$execute as @a[name="$(player)",limit=1] run scoreboard players operation $pid mt.tmp = @s mt.id
execute if score $pid mt.tmp matches 1.. run return 1
# Otherwise the registry. Two records can share a name after a rename (the old
# record keeps it until that player rejoins); the newest record is taken and
# the op is told, instead of failing on the duplicate (stress fix).
data modify storage mart:tmp lk set value []
$data modify storage mart:tmp lk append from storage mart:players list[{name:"$(player)"}]
execute store result score $lkn mt.tmp run data get storage mart:tmp lk
execute store result score $pid mt.tmp run data get storage mart:tmp lk[-1].id
data remove storage mart:tmp lk
$execute if score $lkn mt.tmp matches 2.. run tellraw @s ["",{"text":"More than one player has been called $(player). Using the newest account, #","color":"yellow"},{"score":{"name":"$pid","objective":"mt.tmp"},"color":"white"},{"text":".","color":"yellow"}]
