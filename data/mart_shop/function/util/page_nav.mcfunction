# Prev / next buttons. Input: @s mt.page, $pages, $owner_view.

data modify storage mart:tmp nav set value {}
execute store result storage mart:tmp nav.page int 1 run scoreboard players get @s mt.page
execute store result storage mart:tmp nav.pages int 1 run scoreboard players get $pages mt.tmp
scoreboard players operation $c mt.tmp = @s mt.page
scoreboard players remove $c mt.tmp 1
execute if score $owner_view mt.tmp matches 1 run scoreboard players add $c mt.tmp 21800000
execute if score $owner_view mt.tmp matches 0 run scoreboard players add $c mt.tmp 21700000
execute store result storage mart:tmp nav.prev int 1 run scoreboard players get $c mt.tmp
scoreboard players add $c mt.tmp 2
execute store result storage mart:tmp nav.next int 1 run scoreboard players get $c mt.tmp
function mart_shop:util/page_nav_show with storage mart:tmp nav
