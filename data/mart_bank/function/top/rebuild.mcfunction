# mart_bank:top/rebuild
# -----------------------------------------------------------------------------
# Starts a recount of the top 10. The work list lives in mart_bank:data topb
# (so it survives between ticks and restarts) and is worked through 300
# players a tick by top/rebuild_tick.
# -----------------------------------------------------------------------------

data modify storage mart_bank:data topb set value {top:[]}
data modify storage mart_bank:data topb.list set from storage mart:players list
schedule function mart_bank:top/rebuild_tick 1t replace
