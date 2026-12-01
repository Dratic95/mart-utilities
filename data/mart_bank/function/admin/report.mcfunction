# mart_bank:admin/report
# Tells the op the player's balance after a change. Input: $pid.

data modify storage mart:tmp bk set value {}
execute store result storage mart:tmp bk.id int 1 run scoreboard players get $pid mt.tmp
function mart_bank:api/get with storage mart:tmp bk
function mart_bank:admin/report_show with storage mart:tmp bk
