# mart_shop:owner/relocate
# Moves the stall to the spot in front of @s (also repairs a lost stall).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load_ctx_managed
execute if score $ok mt.tmp matches 0 run return 0
execute rotated ~ 0 positioned ^ ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function mart_shop:owner/relocate_at
