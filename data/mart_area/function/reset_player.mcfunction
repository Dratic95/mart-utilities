# mart_area:reset_player
# Join/rejoin: drop caches, the saved safe spot (it may be from another
# session) and any interaction lock; enforcement re-evaluates within a second.

scoreboard players reset @s mt.ok_area
scoreboard players reset @s mt.no_area
scoreboard players reset @s mt.sx
scoreboard players reset @s mt.sy
scoreboard players reset @s mt.sz
scoreboard players reset @s mt.sdim
scoreboard players reset @s mt.preview
scoreboard players reset @s mt.pu
scoreboard players reset @s mt.pu_area
tag @s remove mt.near
# Joining inside an area is handled at once, not on the next second (stress fix).
scoreboard players set @s mt.a_force 60
tag @s remove mt.lock_now
function mart_area:lock/release
