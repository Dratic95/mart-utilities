# mart_tp:home/go
# Input: $slot. Context: as/at the player.

scoreboard players set $act mt.tmp 2
scoreboard players operation $arg mt.tmp = $slot mt.tmp
function mart_tp:move/request
