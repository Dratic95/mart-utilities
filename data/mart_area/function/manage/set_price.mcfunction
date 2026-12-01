# Input: $num (price), @s mt.ctx_qty (period).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:manage/load_owned
execute if score $ok mt.tmp matches 0 run return 0
scoreboard players operation $period mt.tmp = @s mt.ctx_period
execute unless score $period mt.tmp matches 1..3 run return run function mart:util/stale
execute unless score $num mt.tmp matches 1.. run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"The price must be at least 1 MB.","color":"red"}]
execute if score $num mt.tmp > #shop.price mt.cfg run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"The highest allowed price is ","color":"red"},{"score":{"name":"#shop.price","objective":"mt.cfg"},"color":"white"},{"text":" MB.","color":"red"}]
function mart_area:manage/write_price
