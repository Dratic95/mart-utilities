# mart_claim:rules/colors
# Button colours for rights $v into mart:tmp ed: the current choice is
# green, the others gray (b0 none, b1 use, b2 build, e0 entities off, e1 on).

data modify storage mart:tmp ed merge value {b0:"gray",b1:"gray",b2:"gray",e0:"gray",e1:"gray"}
scoreboard players operation $ve mt.tmp = $v mt.tmp
scoreboard players operation $ve mt.tmp %= #2 mt.const
scoreboard players operation $vb mt.tmp = $v mt.tmp
scoreboard players operation $vb mt.tmp -= $ve mt.tmp
execute if score $vb mt.tmp matches ..1 run data modify storage mart:tmp ed.b0 set value "green"
execute if score $vb mt.tmp matches 2..3 run data modify storage mart:tmp ed.b1 set value "green"
execute if score $vb mt.tmp matches 4.. run data modify storage mart:tmp ed.b2 set value "green"
execute if score $ve mt.tmp matches 0 run data modify storage mart:tmp ed.e0 set value "green"
execute if score $ve mt.tmp matches 1 run data modify storage mart:tmp ed.e1 set value "green"
