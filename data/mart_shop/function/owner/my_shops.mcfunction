# mart_shop:owner/my_shops
# Lists the shops @s owns (plus admin shops for mt.admin), with buttons to
# manage them and to create a new one. Context: as/at the player.

tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Your shops","color":"white"}]
scoreboard players operation $me mt.tmp = @s mt.id
scoreboard players set $count mt.tmp 0
data modify storage mart:tmp ms set from storage mart_shop:data shops
execute if data storage mart:tmp ms[0] run function mart_shop:owner/my_shops_step
data remove storage mart:tmp ms
execute if score $count mt.tmp matches 0 run tellraw @s ["",{"text":"  You don't own any shops yet.","color":"dark_gray"}]

execute if score $count mt.tmp < #shop.max mt.cfg run tellraw @s ["",{"text":"  "},{"text":"[Create a shop here]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 20100000"},"hoverEvent":{"action":"show_text","contents":"Places a stall on the spot in front of you"}},{"text":"  (","color":"dark_gray"},{"score":{"name":"$count","objective":"mt.tmp"},"color":"dark_gray"},{"text":"/","color":"dark_gray"},{"score":{"name":"#shop.max","objective":"mt.cfg"},"color":"dark_gray"},{"text":" used)","color":"dark_gray"}]
execute if score $count mt.tmp >= #shop.max mt.cfg run tellraw @s ["",{"text":"  You've reached the limit of ","color":"gray"},{"score":{"name":"#shop.max","objective":"mt.cfg"},"color":"white"},{"text":" shops.","color":"gray"}]
tellraw @s ["",{"text":"  To sell something: stand near your stall, hold the item and type ","color":"dark_gray"},{"text":"/trigger shopsell set <price>","color":"gray","clickEvent":{"action":"suggest_command","value":"/trigger shopsell set "}}]
