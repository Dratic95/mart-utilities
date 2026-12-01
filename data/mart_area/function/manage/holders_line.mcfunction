scoreboard players add $holders mt.tmp 1
# Only the rows of the page being shown.
execute unless score $holders mt.tmp > $lskip mt.tmp run return 0
execute if score $holders mt.tmp > $lend mt.tmp run return 0
function mart_deals:discount/time_left
data modify storage mart:tmp line set value {}
data modify storage mart:tmp line.p set from storage mart:tmp hp[0].p
data modify storage mart:tmp line.when set from storage mart:tmp dr.when
function mart_area:manage/holders_show with storage mart:tmp line
