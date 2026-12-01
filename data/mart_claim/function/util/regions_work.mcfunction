# Counts the next chunk, or loads the next owner's chunk list, and repeats
# until 1,000 steps were done this tick ($rgb) or nothing is left.
execute if data storage mart_claim:data rebuild.rl[0] run function mart_claim:util/regions_one
execute unless data storage mart_claim:data rebuild.rl[0] if data storage mart_claim:data rebuild.rr[0] run function mart_claim:util/regions_next_owner
execute unless data storage mart_claim:data rebuild.rl[0] unless data storage mart_claim:data rebuild.rr[0] run return 0
execute if score $rgb mt.tmp matches ..999 run function mart_claim:util/regions_work
