# Context: as a listed player.
data modify storage mart:tmp line set value {}
execute store result storage mart:tmp line.id int 1 run scoreboard players get @s mt.id
scoreboard players operation $c mt.tmp = @s mt.id
scoreboard players add $c mt.tmp 31100000
execute store result storage mart:tmp line.code int 1 run scoreboard players get $c mt.tmp
function mart_deals:discount/pick_line_show with storage mart:tmp line
