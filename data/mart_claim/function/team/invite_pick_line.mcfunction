# One row of the invite picker. Context: as the listed player.
scoreboard players add $tlisted mt.tmp 1
data modify storage mart:tmp line set value {}
scoreboard players operation $code mt.tmp = @s mt.id
scoreboard players add $code mt.tmp 70200000
execute store result storage mart:tmp line.code int 1 run scoreboard players get $code mt.tmp
function mart_claim:team/invite_pick_show with storage mart:tmp line
