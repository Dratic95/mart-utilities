# mart_claim:util/region_change
# -----------------------------------------------------------------------------
# Region index: how many chunks are claimed in each 8x8 block of chunks
# (regions."<d>.<x>.<z>"). A rights ring with nothing claimed in its regions
# is all wilderness and needs no chunk lookups (ring/build).
# Input: mart:tmp rg.d, $rgx $rgz (chunk coordinates), $rgd (+1 or -1).
# Added in the performance pass: a ring rebuild took ~350 us before.
# -----------------------------------------------------------------------------

scoreboard players operation $rgx mt.tmp /= #8 mt.const
scoreboard players operation $rgz mt.tmp /= #8 mt.const
execute store result storage mart:tmp rg.x int 1 run scoreboard players get $rgx mt.tmp
execute store result storage mart:tmp rg.z int 1 run scoreboard players get $rgz mt.tmp
function mart_claim:util/region_apply with storage mart:tmp rg
