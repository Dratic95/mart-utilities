# mart_claim:api/refresh
# Called right after a teleport puts @s somewhere new: check them at once,
# then every tick for 2 seconds. Context: as the player.

execute unless score #on.claim mt.cfg matches 1 run return 0
scoreboard players set @s mt.cl_force 40
tag @s add mt.cl_hot
execute if entity @s[gamemode=!creative,gamemode=!spectator,tag=!mt.bypass] at @s run function mart_claim:enforce/tick
