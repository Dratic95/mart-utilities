# Gives an old kiosk part (@s) the owner of its area as mt.owner.
data modify storage mart:tmp kb set value {}
execute store result storage mart:tmp kb.id int 1 run scoreboard players get @s mt.aid
function mart_area:kiosk/backfill_m with storage mart:tmp kb
