data modify storage mart:tmp qd set from storage mart:tmp ka[0].dim
execute store success score $diff mt.tmp run data modify storage mart:tmp qd set from storage mart:tmp kd
execute if score $diff mt.tmp matches 0 run function mart_claim:claim/area_box
execute if score $ahit mt.tmp matches 1.. run return 0
data remove storage mart:tmp ka[0]
execute if data storage mart:tmp ka[0] run function mart_claim:claim/area_step
