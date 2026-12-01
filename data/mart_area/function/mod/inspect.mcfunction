# /trigger areareview set <id>: one area with moderator actions. Input: $aid.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:util/load
execute if score $ok mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"There's no area with that id.","color":"red"}]
data modify storage mart:tmp me set from storage mart:tmp ar
function mart_area:mod/line_args
execute if data storage mart:tmp ar{status:0} run return run function mart_area:mod/queue_show with storage mart:tmp line
function mart_area:mod/inspect_show with storage mart:tmp line
