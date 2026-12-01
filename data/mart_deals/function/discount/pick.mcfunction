# mart_deals:discount/pick - Input: $v (player id).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_deals:target/load
execute if score $ok mt.tmp matches 0 run return 0
execute if score $v mt.tmp = @s mt.id run return run tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"You can't give yourself a discount.","color":"red"}]
data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.id int 1 run scoreboard players get $v mt.tmp
scoreboard players set $exists mt.tmp 0
execute store result score $exists mt.tmp run function mart:util/player_exists with storage mart:tmp args
execute if score $exists mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"There's no player with that id.","color":"red"}]
scoreboard players operation @s mt.w_p = $v mt.tmp
scoreboard players set @s mt.w_scope 0
execute if score @s mt.w_kind matches 2 run return run function mart_deals:discount/type_menu
function mart_deals:discount/scope_menu
