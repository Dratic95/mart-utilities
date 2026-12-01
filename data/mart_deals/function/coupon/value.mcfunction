# mart_deals:coupon/value - step 2: this shop/area only, or all of yours?
# Input: $v (MB off).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_deals:target/load
execute if score $ok mt.tmp matches 0 run return 0
execute unless score $v mt.tmp matches 1.. run return run tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"A coupon must be worth at least 1 MB.","color":"red"}]
execute if score $v mt.tmp > #shop.price mt.cfg run return run tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"A coupon can be worth at most ","color":"red"},{"score":{"name":"#shop.price","objective":"mt.cfg"},"color":"white"},{"text":" MB.","color":"red"}]
scoreboard players operation @s mt.w_v = $v mt.tmp
execute if score @s mt.w_kind matches 1 run tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"Where can it be used? ","color":"gray"},{"text":"[Only this shop]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set 30400001"}},{"text":" "},{"text":"[All my shops]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set 30400000"},"hoverEvent":{"action":"show_text","contents":"For an admin shop: every admin shop"}}]
execute if score @s mt.w_kind matches 2 run tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"Where can it be used? ","color":"gray"},{"text":"[Only this area]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set 30400001"}},{"text":" "},{"text":"[All my areas]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set 30400000"}}]
