# Keeps pl[0] when it is someone else's pass that is still running.
execute store result score $pp mt.tmp run data get storage mart:tmp pl[0].p
execute store result score $pt mt.tmp run data get storage mart:tmp pl[0].until
execute unless score $pp mt.tmp = $me mt.tmp if score $pt mt.tmp > #now mt.tmp run data modify storage mart:tmp ar.passes append from storage mart:tmp pl[0]
data remove storage mart:tmp pl[0]
execute if data storage mart:tmp pl[0] run function mart_area:pass/write_keep
