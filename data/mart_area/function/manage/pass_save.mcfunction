# Stores $v as the pass rights of mart:tmp ar, refreshes its index entry
# (enforcement reads pass rights from there) and redraws the menu.

execute store result storage mart:tmp ar.pp int 1 run scoreboard players get $v mt.tmp
function mart_area:util/save
function mart_area:index/remove
function mart_area:index/add
# index/remove also took it off the hot list; put it back until the next
# proximity pass so nobody slips in meanwhile (review fix, loop 1).
data modify storage mart_area:data hot append from storage mart:tmp ie
execute store result score #hot mt.tmp run data get storage mart_area:data hot
function mart_area:manage/view
