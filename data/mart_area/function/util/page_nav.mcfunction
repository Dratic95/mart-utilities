# Macro args: code (409 or 500). Page line and buttons when there is more than
# one page. Input: $holders (rows in total), $lpage, $lend.
scoreboard players operation $lpages mt.tmp = $holders mt.tmp
scoreboard players add $lpages mt.tmp 19
scoreboard players operation $lpages mt.tmp /= #20 mt.const
execute if score $lpages mt.tmp matches ..0 run scoreboard players set $lpages mt.tmp 1
# Past the last page (an old button, or the list got shorter): nothing was
# listed, so say so and offer the last page.
scoreboard players set $lempty mt.tmp 0
execute if score $lpage mt.tmp > $lpages mt.tmp run scoreboard players set $lempty mt.tmp 1
# One page and on it: no page line at all.
execute unless score $holders mt.tmp matches 21.. if score $lempty mt.tmp matches 0 run return 0
execute if score $lempty mt.tmp matches 1 run tellraw @s ["",{"text":"  That page is empty now: there are only ","color":"gray"},{"score":{"name":"$lpages","objective":"mt.tmp"},"color":"white"},{"text":" pages.","color":"gray"}]
# The page after the last one, so [Previous page] opens the last page itself.
execute if score $lempty mt.tmp matches 1 run scoreboard players operation $lpage mt.tmp = $lpages mt.tmp
execute if score $lempty mt.tmp matches 1 run scoreboard players add $lpage mt.tmp 1
data modify storage mart:tmp pg set value {}
$scoreboard players set $lc mt.tmp $(code)
scoreboard players operation $lc mt.tmp *= #100000 mt.const
scoreboard players operation $ln mt.tmp = $lc mt.tmp
scoreboard players operation $ln mt.tmp += $lpage mt.tmp
scoreboard players add $ln mt.tmp 1
scoreboard players operation $lp mt.tmp = $lc mt.tmp
scoreboard players operation $lp mt.tmp += $lpage mt.tmp
scoreboard players remove $lp mt.tmp 1
execute store result storage mart:tmp pg.next int 1 run scoreboard players get $ln mt.tmp
execute store result storage mart:tmp pg.prev int 1 run scoreboard players get $lp mt.tmp
execute if score $lempty mt.tmp matches 0 run tellraw @s ["",{"text":"  Page ","color":"dark_gray"},{"score":{"name":"$lpage","objective":"mt.tmp"},"color":"gray"},{"text":" of ","color":"dark_gray"},{"score":{"name":"$lpages","objective":"mt.tmp"},"color":"gray"},{"text":" (","color":"dark_gray"},{"score":{"name":"$holders","objective":"mt.tmp"},"color":"gray"},{"text":" in all)","color":"dark_gray"}]
execute if score $lpage mt.tmp matches 2.. run function mart_area:util/page_prev with storage mart:tmp pg
execute if score $lpage mt.tmp < $lpages mt.tmp run function mart_area:util/page_next with storage mart:tmp pg
data remove storage mart:tmp pg
