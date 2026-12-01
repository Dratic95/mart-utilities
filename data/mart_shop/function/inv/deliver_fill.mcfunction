# Context: as the freshly summoned item entity. Input: $c, tpl, dv.uuid.

data modify entity @s Item set from storage mart:tmp tpl
execute store result entity @s Item.count int 1 run scoreboard players get $c mt.tmp
data modify entity @s Owner set from storage mart:tmp dv.uuid
data modify entity @s Motion set value [0.0d,0.0d,0.0d]
tag @s remove mt.new
