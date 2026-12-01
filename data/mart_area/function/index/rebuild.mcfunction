# mart_area:index/rebuild
# -----------------------------------------------------------------------------
# Rebuilds the enforcement index: one small entry per ACTIVE area with its
# boxes precomputed for the current config (core, lock strip, proximity).
# Runs on load, on config/apply and never during normal play.
# -----------------------------------------------------------------------------

data modify storage mart_area:data index set value []
data modify storage mart_area:data ib set value []
data modify storage mart:tmp rb set from storage mart_area:data areas
execute if data storage mart:tmp rb[0] run function mart_area:index/rebuild_step
data remove storage mart:tmp rb
