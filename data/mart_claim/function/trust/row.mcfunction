# mart_claim:trust/row
# One trusted player. Macro args: p (player id), b (their rights).
# Button codes carry p * 10 + choice, so ids up to 9999 fit.

$scoreboard players set $v mt.tmp $(b)
$scoreboard players set $tp mt.tmp $(p)
data modify storage mart:tmp ed set value {}
$data modify storage mart:tmp ed.p set value $(p)
function mart_claim:rules/colors
scoreboard players operation $code mt.tmp = $tp mt.tmp
scoreboard players operation $code mt.tmp *= #10 mt.const
scoreboard players add $code mt.tmp 62200000
execute store result storage mart:tmp ed.k0 int 1 run scoreboard players get $code mt.tmp
scoreboard players add $code mt.tmp 1
execute store result storage mart:tmp ed.k1 int 1 run scoreboard players get $code mt.tmp
scoreboard players add $code mt.tmp 1
execute store result storage mart:tmp ed.k2 int 1 run scoreboard players get $code mt.tmp
scoreboard players add $code mt.tmp 99998
execute store result storage mart:tmp ed.q0 int 1 run scoreboard players get $code mt.tmp
scoreboard players add $code mt.tmp 1
execute store result storage mart:tmp ed.q1 int 1 run scoreboard players get $code mt.tmp
scoreboard players operation $code mt.tmp = $tp mt.tmp
scoreboard players add $code mt.tmp 62400000
execute store result storage mart:tmp ed.rm int 1 run scoreboard players get $code mt.tmp
function mart_claim:trust/row_show with storage mart:tmp ed
