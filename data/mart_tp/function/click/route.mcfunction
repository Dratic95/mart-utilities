# mart_tp:click/route
# Routes teleport menu clicks. Input: $act (1-99), $arg.
# Context: as/at the player.

execute if score $act mt.tmp matches 1..2 run scoreboard players operation $type mt.tmp = $act mt.tmp
execute if score $act mt.tmp matches 1..2 run scoreboard players operation $target mt.tmp = $arg mt.tmp
execute if score $act mt.tmp matches 1..2 run return run function mart_tp:request/send
execute if score $act mt.tmp matches 3 run return run function mart_tp:request/accept
execute if score $act mt.tmp matches 4 run return run function mart_tp:request/deny
execute if score $act mt.tmp matches 5 run return run function mart_tp:request/cancel

scoreboard players operation $slot mt.tmp = $arg mt.tmp
execute if score $act mt.tmp matches 6 run return run function mart_tp:home/go
execute if score $act mt.tmp matches 7 run return run function mart_tp:home/set
execute if score $act mt.tmp matches 8 run return run function mart_tp:home/delete_ask
execute if score $act mt.tmp matches 9 run return run function mart_tp:home/delete

scoreboard players operation $warp mt.tmp = $arg mt.tmp
execute if score $act mt.tmp matches 10 run return run function mart_tp:warp/go
execute if score $act mt.tmp matches 11 run return run function mart_tp:rtp/start
execute if score $act mt.tmp matches 12 run return run function mart_tp:home/menu
execute if score $act mt.tmp matches 13 run return run function mart_tp:warp/menu
execute if score $act mt.tmp matches 14 run return run function mart_tp:request/menu {type:1}
execute if score $act mt.tmp matches 15 run return run function mart_tp:request/menu {type:2}
execute if score $act mt.tmp matches 16 run return run function mart_tp:cmd/back
execute if score $act mt.tmp matches 17 run return run function mart_tp:cmd/spawn

function mart:util/stale
