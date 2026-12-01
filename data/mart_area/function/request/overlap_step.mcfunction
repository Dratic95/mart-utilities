# Sets $ohit to the id of the first area in mart:tmp ov that overlaps the
# request ($rx1..$rx2, $rz1..$rz2, dimension drf.c1.dim).

data modify storage mart:tmp qd set from storage mart:tmp ov[0].dim
execute store success score $diff mt.tmp run data modify storage mart:tmp qd set from storage mart:tmp drf.c1.dim
execute if score $diff mt.tmp matches 0 run function mart_area:request/overlap_check
execute if score $ohit mt.tmp matches 1.. run return 0
data remove storage mart:tmp ov[0]
execute if data storage mart:tmp ov[0] run function mart_area:request/overlap_step
