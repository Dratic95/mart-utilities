# mart_area:query/at
# Which active area contains column mart:tmp dest.{dim,bx,bz}?
# Output: $qhit = area id, or 0. One pass over the small index.

scoreboard players set $qhit mt.tmp 0
execute store result score $qx mt.tmp run data get storage mart:tmp dest.bx
execute store result score $qz mt.tmp run data get storage mart:tmp dest.bz
data modify storage mart:tmp qs set from storage mart_area:data index
execute if data storage mart:tmp qs[0] run function mart_area:query/at_step
data remove storage mart:tmp qs
