# mart_area:manage/open - management menu of area $aid.

scoreboard players operation @s mt.ctx_area = $aid mt.tmp
function mart:player/forget_prices
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:manage/load_owned
execute if score $ok mt.tmp matches 1 run function mart_area:manage/view
