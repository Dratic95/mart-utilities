# mart_tp:cmd/tpa
# /trigger tpa            -> menu of online players
# /trigger tpa set <id>   -> request to teleport to player #id
# Context: as/at the player.

scoreboard players operation $in mt.tmp = @s tpa
scoreboard players set @s tpa 0
scoreboard players enable @s tpa
execute unless score #on.tp mt.cfg matches 1 run return run function mart:util/disabled

execute if score $in mt.tmp matches 1 run return run function mart_tp:request/menu {type:1}
scoreboard players operation $target mt.tmp = $in mt.tmp
scoreboard players set $type mt.tmp 1
function mart_tp:request/send
