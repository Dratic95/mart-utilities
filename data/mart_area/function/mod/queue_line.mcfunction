scoreboard players add $n mt.tmp 1
execute unless score $n mt.tmp > $lskip mt.tmp run return 0
execute if score $n mt.tmp > $lend mt.tmp run return 0
function mart_area:mod/line_args
function mart_area:mod/queue_show with storage mart:tmp line
