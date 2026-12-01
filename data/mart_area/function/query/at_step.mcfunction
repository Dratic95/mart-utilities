data modify storage mart:tmp qd set from storage mart:tmp qs[0].dim
execute store success score $diff mt.tmp run data modify storage mart:tmp qd set from storage mart:tmp dest.dim
execute if score $diff mt.tmp matches 0 run function mart_area:query/at_bounds
execute if score $qhit mt.tmp matches 1.. run return 0
data remove storage mart:tmp qs[0]
execute if data storage mart:tmp qs[0] run function mart_area:query/at_step
