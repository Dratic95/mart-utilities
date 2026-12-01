# mart_claim:util/oname
# Display name of owner $o for chat: mart:tmp on {o, n (player id to name),
# s (suffix)}. Teams show as "<leader>'s team".
data modify storage mart:tmp on set value {s:""}
execute store result storage mart:tmp on.o int 1 run scoreboard players get $o mt.tmp
execute store result storage mart:tmp on.n int 1 run scoreboard players get $o mt.tmp
execute if score $o mt.tmp matches 1000001.. run function mart_claim:util/oname_team with storage mart:tmp on
