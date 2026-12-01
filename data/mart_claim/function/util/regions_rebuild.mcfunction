# mart_claim:util/regions_rebuild
# -----------------------------------------------------------------------------
# Rebuilds the region index from every owner's chunk list, in batches (about
# 1,000 chunks or owners per tick, util/regions_tick) so no tick hits the
# command limit. Owners are found through the player registry (plus 0, the
# server), because NBT compounds can't be walked by key. While it runs the
# flag rv is missing and ring/any_near answers "maybe", so no land reads as
# wilderness by mistake. Runs after load when rv is missing, or by hand.
# Review fix (loop 4): rv is removed first, so a cut-short run is safe.
# -----------------------------------------------------------------------------

data remove storage mart_claim:data rv
data modify storage mart_claim:data regions set value {}
data modify storage mart_claim:data rebuild set value {rr:[],rl:[]}
data modify storage mart_claim:data rebuild.rr set from storage mart:players list
data modify storage mart_claim:data rebuild.rr append value {id:0}
# Teams own land too but aren't in the player registry: add every team id that
# was ever handed out and still has chunks (review fix, teams loop 1: team
# chunks were left out of the index, so they read as wilderness).
# Live teams are listed in tids (review fix, teams loop 2): walking every id ever handed
# out could pass the command limit on a long-running server.
data modify storage mart_claim:data rebuild.rr append from storage mart_claim:data tids[]
schedule function mart_claim:util/regions_tick 1t replace
