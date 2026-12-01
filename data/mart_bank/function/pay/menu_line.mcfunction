# mart_bank:pay/menu_line
# Context: as the listed player.

data modify storage mart:tmp line set value {}
execute store result storage mart:tmp line.id int 1 run scoreboard players get @s mt.id
scoreboard players operation $code mt.tmp = @s mt.id
scoreboard players add $code mt.tmp 11000000
execute store result storage mart:tmp line.code int 1 run scoreboard players get $code mt.tmp
function mart_bank:pay/menu_line_show with storage mart:tmp line
