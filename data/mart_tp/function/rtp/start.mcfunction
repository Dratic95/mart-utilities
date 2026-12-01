# mart_tp:rtp/start
# Checks the cooldown and dimension, then starts a random teleport.
# Context: as/at the player.

execute if score @s mt.rtp_cd > #now mt.tmp run return run function mart_tp:rtp/cooldown_msg
execute if dimension minecraft:the_nether unless score #rtp.nether mt.cfg matches 1 run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Random teleport is turned off in the Nether.","color":"red"}]
execute if dimension minecraft:the_end unless score #rtp.end mt.cfg matches 1 run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Random teleport is turned off in the End.","color":"red"}]
execute unless dimension minecraft:overworld unless dimension minecraft:the_nether unless dimension minecraft:the_end run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Random teleport doesn't work in this dimension.","color":"red"}]

scoreboard players set $act mt.tmp 4
scoreboard players set $arg mt.tmp 0
function mart_tp:move/request
