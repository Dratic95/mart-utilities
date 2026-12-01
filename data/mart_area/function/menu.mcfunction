# mart_area:menu
# The areas menu: request in progress, your areas, areas near you, passes
# you hold, and the review queue for moderators. Context: as/at the player.

tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Areas","color":"white"}]
function mart_area:request/summary

# Your areas and your passes (one pass over the areas list)
scoreboard players operation $me mt.tmp = @s mt.id
data modify storage mart:tmp ml set from storage mart_area:data areas
execute if data storage mart:tmp ml[0] run function mart_area:menu_step
data remove storage mart:tmp ml

# Areas near you
data modify storage mart:tmp dest set value {}
data modify storage mart:tmp pos set from entity @s Pos
data modify storage mart:tmp dest.dim set from entity @s Dimension
execute store result score $qx mt.tmp run data get storage mart:tmp pos[0]
execute store result score $qz mt.tmp run data get storage mart:tmp pos[2]
data modify storage mart:tmp qs set from storage mart_area:data index
execute if data storage mart:tmp qs[0] run function mart_area:menu_near_step
data remove storage mart:tmp qs

execute if entity @s[tag=mt.mod] run tellraw @s ["",{"text":"  "},{"text":"[Moderator: review queue]","color":"gold","clickEvent":{"action":"run_command","value":"/trigger mt.click set 50000000"}}]
