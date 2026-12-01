# One row of the trust picker. Context: as the listed player.
data modify storage mart:tmp line set value {}
scoreboard players operation $code mt.tmp = @s mt.id
scoreboard players add $code mt.tmp 62100000
execute store result storage mart:tmp line.code int 1 run scoreboard players get $code mt.tmp
function mart_claim:trust/pick_show with storage mart:tmp line
