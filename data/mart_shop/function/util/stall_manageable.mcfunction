# mart_shop:util/stall_manageable
# Context: as a stall hitbox. Returns 1 if the player tagged mt.viewer
# (whose id is in $me) may manage this stall.

execute if score @s mt.owner = $me mt.tmp run return 1
execute if score @s mt.owner matches 0 if entity @a[tag=mt.viewer,tag=mt.admin] run return 1
return 0
