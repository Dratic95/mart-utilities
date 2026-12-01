# mart_area:pass/warn_check
# Once a second for players inside an area on a pass: one warning when a
# minute or less is left, with a button to renew. (Review fix: a flag replaces
# a narrow time window, which could be skipped if the pass end changed.)

scoreboard players operation $left mt.tmp = @s mt.pu
scoreboard players operation $left mt.tmp -= #now mt.tmp
execute if score $left mt.tmp matches 1201.. run return run tag @s remove mt.pwarn
execute unless score $left mt.tmp matches 1..1200 run return 0
execute if entity @s[tag=mt.pwarn] run return 0
tag @s add mt.pwarn
data modify storage mart:tmp pw set value {}
execute store result score $c mt.tmp run scoreboard players get @s mt.pu_area
scoreboard players add $c mt.tmp 41000000
execute store result storage mart:tmp pw.code int 1 run scoreboard players get $c mt.tmp
function mart_area:pass/warn with storage mart:tmp pw
