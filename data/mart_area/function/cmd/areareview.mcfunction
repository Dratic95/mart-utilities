# mart_area:cmd/areareview
# Moderators only (tag mt.mod).
# /trigger areareview          -> pending requests
# /trigger areareview set <id> -> one area, with moderator actions

scoreboard players operation $n mt.tmp = @s areareview
scoreboard players set @s areareview 0
scoreboard players enable @s areareview
execute unless score #on.area mt.cfg matches 1 run return run function mart:util/disabled
execute unless entity @s[tag=mt.mod] run return run function mart:util/no_permission
execute if score $n mt.tmp matches 1 run scoreboard players set $lpage mt.tmp 1
execute if score $n mt.tmp matches 1 run return run function mart_area:mod/queue
scoreboard players operation $aid mt.tmp = $n mt.tmp
function mart_area:mod/inspect
