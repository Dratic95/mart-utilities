scoreboard players operation @s mt.cl_kmsg = #now mt.tmp
scoreboard players add @s mt.cl_kmsg 60
scoreboard players operation $o mt.tmp = @s mt.cl_o
# Server land has no owner name (review fix, teams loop 1).
execute if score $o mt.tmp matches 0 run return run title @s actionbar {"text":"This land is private.","color":"red"}
function mart_claim:util/oname
function mart_claim:enforce/keepout_msg_m with storage mart:tmp on
