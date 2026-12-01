# Macro args: period (1-3), label (fixed text). Input: $price, $dtype, $dpct.
scoreboard players set $any mt.tmp 1
scoreboard players operation $unit mt.tmp = $price mt.tmp
execute if score $dtype mt.tmp matches 1 run function mart_deals:discount/apply_pct
data modify storage mart:tmp pp set value {}
$data modify storage mart:tmp pp.label set value "$(label)"
execute store result storage mart:tmp pp.unit int 1 run scoreboard players get $unit mt.tmp
# Shown price per period; pass/buy never charges more (stress fix).
$scoreboard players set $pp mt.tmp $(period)
execute if score $pp mt.tmp matches 1 run scoreboard players operation @s mt.ctx_pp1 = $unit mt.tmp
execute if score $pp mt.tmp matches 2 run scoreboard players operation @s mt.ctx_pp2 = $unit mt.tmp
execute if score $pp mt.tmp matches 3 run scoreboard players operation @s mt.ctx_pp3 = $unit mt.tmp
$scoreboard players set $c mt.tmp $(period)
scoreboard players add $c mt.tmp 41100000
execute store result storage mart:tmp pp.code int 1 run scoreboard players get $c mt.tmp
function mart_area:pass/view_price_show with storage mart:tmp pp
