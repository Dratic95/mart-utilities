# Owner view of mart:tmp ar.

data modify storage mart:tmp mv set value {}
data modify storage mart:tmp mv.id set from storage mart:tmp ar.id
data modify storage mart:tmp mv.x1 set from storage mart:tmp ar.x1
data modify storage mart:tmp mv.z1 set from storage mart:tmp ar.z1
data modify storage mart:tmp mv.x2 set from storage mart:tmp ar.x2
data modify storage mart:tmp mv.z2 set from storage mart:tmp ar.z2
data modify storage mart:tmp mv.dn set from storage mart:tmp ar.dn
data modify storage mart:tmp mv.h set from storage mart:tmp ar.prices.h
data modify storage mart:tmp mv.d set from storage mart:tmp ar.prices.d
data modify storage mart:tmp mv.w set from storage mart:tmp ar.prices.w
function mart_area:manage/count_holders
execute store result storage mart:tmp mv.n int 1 run scoreboard players get $holders mt.tmp
function mart_area:manage/view_show with storage mart:tmp mv
function mart_area:manage/pass_rights_show
