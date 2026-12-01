# mart_tp:warp/go
# Input: $warp (warp id). Context: as/at the player.

scoreboard players set $act mt.tmp 3
scoreboard players operation $arg mt.tmp = $warp mt.tmp
function mart_tp:move/request
