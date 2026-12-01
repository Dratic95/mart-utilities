# mart_bank:top/show
# Richest players. The ranking is cached for bank.baltop_cache seconds so
# repeated use stays cheap; the rebuild walks every registered player once.

execute store result score $until mt.tmp run data get storage mart_bank:data top_until
execute if score $until mt.tmp > #now mt.tmp run return run function mart_bank:top/show_now
# Out of date: recount in batches (top/rebuild_tick) and show the list to
# everyone waiting when it's done, a tick or a few later (stress fix: one
# recount in a single tick hit the command limit past ~4,000 players).
tag @s add mt.bt_wait
execute unless data storage mart_bank:data topb run function mart_bank:top/rebuild
