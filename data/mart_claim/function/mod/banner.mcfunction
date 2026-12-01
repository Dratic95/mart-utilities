# Shown while @s moderates someone else's land (mt.cl_as).
execute if score @s mt.cl_as matches 0 run return run tellraw @s ["",{"text":"  Moderating server land. ","color":"gold"},{"text":"[Land rules]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.click set 63000000"}},{"text":" "},{"text":"[Trust]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.click set 62000000"}},{"text":" "},{"text":"[Stop]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 64600000"}}]
scoreboard players operation $o mt.tmp = @s mt.cl_as
function mart_claim:util/oname
function mart_claim:mod/banner_m with storage mart:tmp on
