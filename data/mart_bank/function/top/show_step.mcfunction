# Shows tl.rows[0] with rank $rank, then recurses.

data modify storage mart:tmp tl.row set from storage mart:tmp tl.rows[0]
execute store result storage mart:tmp tl.row.r int 1 run scoreboard players get $rank mt.tmp
function mart_bank:top/show_line with storage mart:tmp tl.row
data remove storage mart:tmp tl.rows[0]
scoreboard players add $rank mt.tmp 1
execute if data storage mart:tmp tl.rows[0] run function mart_bank:top/show_step
