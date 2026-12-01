# mart_tp:request/menu_line
# One row of the request menu. Context: as the listed player.
# Input: $type. The viewer is tagged mt.viewer.

data modify storage mart:tmp line set value {}
execute store result storage mart:tmp line.id int 1 run scoreboard players get @s mt.id
scoreboard players operation $code mt.tmp = $type mt.tmp
scoreboard players operation $code mt.tmp *= #100000 mt.const
scoreboard players operation $code mt.tmp += @s mt.id
execute store result storage mart:tmp line.code int 1 run scoreboard players get $code mt.tmp
function mart_tp:request/menu_line_show with storage mart:tmp line
