# mart_claim:enforce/keepout
# -----------------------------------------------------------------------------
# @s stands in a chunk whose owner keeps visitors out. Sends them, in order of
# preference: back to their last spot outside (saved less than 30 s ago, same
# dimension), across the nearest chunk edge they may cross, or to spawn.
# They are checked every tick for 2 s afterwards. Context: as/at the player.
# -----------------------------------------------------------------------------

ride @s dismount
execute unless score @s mt.cl_kmsg > #now mt.tmp run function mart_claim:enforce/keepout_msg
scoreboard players set $kdone mt.tmp 0
scoreboard players operation $kage mt.tmp = #now mt.tmp
scoreboard players operation $kage mt.tmp -= @s mt.cl_ot
execute if score @s mt.cl_od = @s mt.cl_dim if score $kage mt.tmp matches 0..600 run function mart_claim:enforce/keepout_back
# A failed spreadplayers retries many times, so after a failure the edge and
# spawn are tried again only every 2 s (review fix, teams loop 2).
# (The short window never cuts a longer one short (review fix, teams loop 3).)
execute if score $kdone mt.tmp matches 0 if score @s mt.cl_kfail > #now mt.tmp unless score @s mt.cl_force matches 2.. run scoreboard players set @s mt.cl_force 2
execute if score $kdone mt.tmp matches 0 if score @s mt.cl_kfail > #now mt.tmp run return 0
execute if score $kdone mt.tmp matches 0 run function mart_claim:enforce/keepout_edge
execute if score $kdone mt.tmp matches 0 if data storage mart_tp:data spawn.dim run function mart_claim:enforce/keepout_spawn
# Nowhere to send them: leave them be. A short force window keeps their
# position fresh each tick, so keepout never acts on an old chunk (review fix, teams loop 2).
execute if score $kdone mt.tmp matches 0 run scoreboard players operation @s mt.cl_kfail = #now mt.tmp
execute if score $kdone mt.tmp matches 0 run scoreboard players add @s mt.cl_kfail 40
execute if score $kdone mt.tmp matches 0 unless score @s mt.cl_force matches 2.. run scoreboard players set @s mt.cl_force 2
execute if score $kdone mt.tmp matches 0 run return 0
effect give @s minecraft:slow_falling 3 0 true
scoreboard players set @s mt.cl_force 40
tag @s add mt.cl_hot
