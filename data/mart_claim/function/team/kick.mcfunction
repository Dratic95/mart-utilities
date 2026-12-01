# mart_claim:team/kick - removes player $arg; the chunks they claimed are unclaimed.
function mart_claim:team/kick_check
execute if score $kok mt.tmp matches 0 run return 0
function mart_claim:team/leave_apply
# Tell them now, or on their next join.
scoreboard players set $kon mt.tmp 0
execute as @a if score @s mt.id = $tp mt.tmp run scoreboard players set $kon mt.tmp 1
execute as @a if score @s mt.id = $tp mt.tmp run function mart_claim:team/kicked_msg
data modify storage mart:tmp nt set value {k:110}
execute store result storage mart:tmp nt.p int 1 run scoreboard players get $tp mt.tmp
execute store result storage mart:tmp nt.a int 1 run scoreboard players get $tjk mt.tmp
execute store result storage mart:tmp nt.b int 1 run scoreboard players get $tjc mt.tmp
execute if score $kon mt.tmp matches 0 run function mart:player/queue_notice with storage mart:tmp nt
tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"Kicked. They kept ","color":"gray"},{"score":{"name":"$tjk","objective":"mt.tmp"},"color":"white"},{"text":" chunk(s); ","color":"gray"},{"score":{"name":"$tjc","objective":"mt.tmp"},"color":"white"},{"text":" over their own allowance were unclaimed.","color":"gray"}]
function mart_claim:team/menu
