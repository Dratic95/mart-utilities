# mart_shop:owner/create
# Creates a player shop with a stall right in front of @s.
# Context: as/at the player.

scoreboard players operation $me mt.tmp = @s mt.id
data modify storage mart:tmp cnt set from storage mart_shop:data shops
data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.p int 1 run scoreboard players get $me mt.tmp
scoreboard players set $count mt.tmp 0
execute store result score $count mt.tmp run function mart_shop:owner/count_owned with storage mart:tmp args
data remove storage mart:tmp cnt
execute if score $count mt.tmp >= #shop.max mt.cfg run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"You've reached the limit of ","color":"red"},{"score":{"name":"#shop.max","objective":"mt.cfg"},"color":"white"},{"text":" shops.","color":"red"}]

data modify storage mart:tmp newshop set value {owner:0,admin:0b}
execute store result storage mart:tmp newshop.owner int 1 run scoreboard players get $me mt.tmp
execute rotated ~ 0 positioned ^ ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function mart_shop:owner/create_at
