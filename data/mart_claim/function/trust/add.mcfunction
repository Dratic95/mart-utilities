# mart_claim:trust/add
# Trusts player $arg on the land @s manages, with every right to start with.

scoreboard players operation $tp mt.tmp = $arg mt.tmp
execute unless function mart_claim:trust/allowed run return 0
execute unless score $tp mt.tmp matches 101..9999 run return run function mart:util/stale
execute if score $tp mt.tmp = $own mt.tmp run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"You don't need to trust yourself.","color":"red"}]
data modify storage mart:tmp cw.p set value 0
execute store result storage mart:tmp cw.p int 1 run scoreboard players get $tp mt.tmp
data modify storage mart:tmp args set value {}
data modify storage mart:tmp args.id set from storage mart:tmp cw.p
# Review fix (pass 0): "execute if function" takes no macro arguments, so
# these checks store the result first.
scoreboard players set $exists mt.tmp 0
execute store result score $exists mt.tmp run function mart:util/player_exists with storage mart:tmp args
execute if score $exists mt.tmp matches 0 run return run function mart:util/stale
# Already on the list: nothing to add.
scoreboard players set $has mt.tmp 0
execute store result score $has mt.tmp run function mart_claim:trust/has with storage mart:tmp cw
execute if score $has mt.tmp matches 1 run return run function mart_claim:trust/menu
function mart_claim:trust/load with storage mart:tmp cw
execute store result score $tn mt.tmp run data get storage mart:tmp tl
execute if score $tn mt.tmp >= #cl.trust mt.cfg run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"You can trust at most ","color":"red"},{"score":{"name":"#cl.trust","objective":"mt.cfg"},"color":"white"},{"text":" players.","color":"red"}]
function mart_claim:util/owner_init with storage mart:tmp cw
data modify storage mart:tmp cw.b set value 5
function mart_claim:trust/write with storage mart:tmp cw
function mart_claim:util/bump
function mart_claim:trust/menu
