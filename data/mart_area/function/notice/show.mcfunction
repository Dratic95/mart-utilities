# mart_area:notice/show
# Notices queued while the player was offline. Macro args: k, a, b.
#   k1 = request approved (a = area id)
#   k2 = request denied (a = area id, b = reason 1..3)
#   k3 = area removed by a moderator (a = area id)

$scoreboard players set $b mt.tmp $(b)
$execute if score $k mt.tmp matches 1 run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Your area request #$(a) was approved! Set pass prices in ","color":"green"},{"text":"/trigger areas","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger areas"}},{"text":".","color":"green"}]
$execute if score $k mt.tmp matches 2 run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Your area request #$(a) was denied.","color":"red"}]
execute if score $k mt.tmp matches 2 if score $b mt.tmp matches 1 run tellraw @s ["",{"text":"  Reason: it covers someone else's build.","color":"gray"}]
execute if score $k mt.tmp matches 2 if score $b mt.tmp matches 2 run tellraw @s ["",{"text":"  Reason: it's too close to other players.","color":"gray"}]
execute if score $k mt.tmp matches 2 if score $b mt.tmp matches 3 run tellraw @s ["",{"text":"  Reason: ask a moderator for details.","color":"gray"}]
$execute if score $k mt.tmp matches 3 run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"A moderator removed your area #$(a).","color":"red"}]
