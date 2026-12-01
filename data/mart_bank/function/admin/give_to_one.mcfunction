# mart_bank:admin/give_to_one
# Pays $sga MB to @s for admin/give_to. Non-players (a selector like @e) and
# unregistered players are ignored. Counts payments in $sgn and refusals
# (balance limit) in $sgf.
# Context: as the player being paid.

execute unless entity @s[type=player] run return 0
scoreboard players operation $pid mt.tmp = @s mt.id
execute unless score $pid mt.tmp matches 1.. run return 0
scoreboard players operation $amt mt.tmp = $sga mt.tmp
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_bank:api/credit
execute if score $ok mt.tmp matches 0 run return run scoreboard players add $sgf mt.tmp 1
scoreboard players set $kind mt.tmp 8
scoreboard players set $other mt.tmp 0
function mart_bank:api/log
scoreboard players add $sgn mt.tmp 1
tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"You received ","color":"gray"},{"score":{"name":"$sga","objective":"mt.tmp"},"color":"yellow"},{"text":" MB from the staff.","color":"gray"}]
