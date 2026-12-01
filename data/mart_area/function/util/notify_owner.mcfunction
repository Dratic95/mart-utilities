# mart_area:util/notify_owner
# Tells the owner of mart:tmp ar about notice $k (with detail $b) now if
# they're online, otherwise on their next join.

data modify storage mart:tmp nt set value {}
data modify storage mart:tmp nt.p set from storage mart:tmp ar.owner
data modify storage mart:tmp nt.a set from storage mart:tmp ar.id
execute store result storage mart:tmp nt.k int 1 run scoreboard players get $k mt.tmp
execute store result storage mart:tmp nt.b int 1 run scoreboard players get $b mt.tmp
execute store result score $ao mt.tmp run data get storage mart:tmp ar.owner
scoreboard players set $online mt.tmp 0
execute as @a if score @s mt.id = $ao mt.tmp run scoreboard players set $online mt.tmp 1
execute as @a if score @s mt.id = $ao mt.tmp run function mart_area:notice/show with storage mart:tmp nt
execute if score $online mt.tmp matches 0 run function mart:player/queue_notice with storage mart:tmp nt
