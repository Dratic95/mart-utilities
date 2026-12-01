# mart_tp:cmd/tpahere
# /trigger tpahere           -> menu of online players
# /trigger tpahere set <id>  -> ask player #id to teleport to you
# Context: as/at the player.

scoreboard players operation $in mt.tmp = @s tpahere
scoreboard players set @s tpahere 0
scoreboard players enable @s tpahere
execute unless score #on.tp mt.cfg matches 1 run return run function mart:util/disabled

execute if score $in mt.tmp matches 1 run return run function mart_tp:request/menu {type:2}
scoreboard players operation $target mt.tmp = $in mt.tmp
scoreboard players set $type mt.tmp 2
function mart_tp:request/send
