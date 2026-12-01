# mart_area:mod/queue - pending requests with review buttons.

tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Area requests waiting for review","color":"white"}]
scoreboard players set $n mt.tmp 0
function mart_area:util/page_start
data modify storage mart:tmp ml set from storage mart_area:data areas
execute if data storage mart:tmp ml[0] run function mart_area:mod/queue_step
data remove storage mart:tmp ml
scoreboard players operation $holders mt.tmp = $n mt.tmp
function mart_area:util/page_nav {code:500}
execute if score $n mt.tmp matches 0 run tellraw @s ["",{"text":"  Nothing to review.","color":"dark_gray"}]
tellraw @s ["",{"text":"  Look up any area with ","color":"dark_gray"},{"text":"/trigger areareview set <id>","color":"gray","clickEvent":{"action":"suggest_command","value":"/trigger areareview set "}}]
