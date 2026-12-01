# mart_shop:owner/load_listing
# Loads @s's current shop + listing (mt.ctx_shop / mt.ctx_item) and checks
# @s may manage it. Returns 1 when everything is in place.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load_ctx_managed
execute if score $ok mt.tmp matches 0 run return 0
scoreboard players operation $slot mt.tmp = @s mt.ctx_item
execute unless score $slot mt.tmp matches 1.. run return run function mart_shop:util/stale0
execute store result score $ok mt.tmp run function mart_shop:util/load_listing
execute if score $ok mt.tmp matches 0 run return run function mart_shop:util/stale0
return 1
