# As a fresh marker at the player: their 512-block region into mart:tmp nb.
execute store result storage mart:tmp nb.x int 1 run data get entity @s Pos[0] 0.001953125
execute store result storage mart:tmp nb.z int 1 run data get entity @s Pos[2] 0.001953125
kill @s
