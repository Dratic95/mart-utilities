# mart_claim:view/pulse - draws @s's outlines once, at their feet height.
scoreboard players remove @s mt.cl_view 10
data modify storage mart:tmp va set value {}
execute store result storage mart:tmp va.p int 1 run scoreboard players get @s mt.id
data modify storage mart:tmp vl set value []
function mart_claim:view/load with storage mart:tmp va
execute if data storage mart:tmp vl[0] run function mart_claim:view/step
execute if score @s mt.cl_view matches ..0 run function mart_claim:view/stop with storage mart:tmp va
