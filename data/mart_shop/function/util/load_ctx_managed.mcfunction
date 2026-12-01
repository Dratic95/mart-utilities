# mart_shop:util/load_ctx_managed
# Loads @s's current shop (mt.ctx_shop) and checks @s may manage it.
# Returns 1 when both hold; otherwise prints why and returns 0.

scoreboard players operation $sid mt.tmp = @s mt.ctx_shop
execute unless score $sid mt.tmp matches 1.. run return run function mart_shop:util/stale0
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load
execute if score $ok mt.tmp matches 0 run return run function mart_shop:util/stale0
execute store result score $ok mt.tmp run function mart_shop:util/can_manage
execute if score $ok mt.tmp matches 0 run return run function mart_shop:util/denied0
return 1
