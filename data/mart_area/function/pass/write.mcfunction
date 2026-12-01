# Replaces @s's pass on mart:tmp ar with one ending at $u, drops passes that
# have run out (keeps the list small), and saves the area.

data modify storage mart:tmp pl set from storage mart:tmp ar.passes
data modify storage mart:tmp ar.passes set value []
execute if data storage mart:tmp pl[0] run function mart_area:pass/write_keep
data remove storage mart:tmp pl
data modify storage mart:tmp np set value {}
execute store result storage mart:tmp np.p int 1 run scoreboard players get $me mt.tmp
execute store result storage mart:tmp np.until int 1 run scoreboard players get $u mt.tmp
data modify storage mart:tmp ar.passes append from storage mart:tmp np
function mart_area:util/save
