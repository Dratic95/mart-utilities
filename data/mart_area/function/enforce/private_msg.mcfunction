# Macro args: id. Rate-limited to one message every 3 seconds.
# (Review fix: the button code is computed as 41000000 + id; gluing digits
# onto a string broke for ids with more than one digit.)
scoreboard players operation @s mt.amsg = #now mt.tmp
scoreboard players add @s mt.amsg 60
data modify storage mart:tmp pm set value {}
$data modify storage mart:tmp pm.id set value $(id)
$scoreboard players set $c mt.tmp $(id)
scoreboard players add $c mt.tmp 41000000
execute store result storage mart:tmp pm.code int 1 run scoreboard players get $c mt.tmp
function mart_area:enforce/private_msg_show with storage mart:tmp pm
