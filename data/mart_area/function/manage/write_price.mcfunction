# Stores $num as the price for $period, saves, redraws.
execute if score $period mt.tmp matches 1 store result storage mart:tmp ar.prices.h int 1 run scoreboard players get $num mt.tmp
execute if score $period mt.tmp matches 2 store result storage mart:tmp ar.prices.d int 1 run scoreboard players get $num mt.tmp
execute if score $period mt.tmp matches 3 store result storage mart:tmp ar.prices.w int 1 run scoreboard players get $num mt.tmp
function mart_area:util/save
function mart_area:manage/view
