# The land rules editor for land cw.o ($v default visitor rights, $x explosions).
data modify storage mart:tmp ed set value {x0:"green",x1:"gray"}
execute if score $x mt.tmp matches 1 run data modify storage mart:tmp ed merge value {x0:"gray",x1:"green"}
function mart_claim:rules/colors
data modify storage mart:tmp ed merge value {y:"green",nn:"gray"}
execute if score $nex mt.tmp matches 1 run data modify storage mart:tmp ed merge value {y:"gray",nn:"green"}
execute if score $own mt.tmp = @s mt.id run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Rules for all your land","color":"white"}]
execute if score $own mt.tmp matches 0 run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Rules for all server land","color":"white"}]
execute if score $own mt.tmp = @s mt.team run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Rules for all your team's land","color":"white"}]
execute if score $own mt.tmp matches 1.. unless score $own mt.tmp = @s mt.id unless score $own mt.tmp = @s mt.team run function mart_claim:rules/land_head
function mart_claim:rules/land_show_m with storage mart:tmp ed
