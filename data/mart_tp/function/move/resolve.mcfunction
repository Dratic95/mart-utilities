# mart_tp:move/resolve
# Loads the destination for $act/$arg into mart:tmp dest and checks it is not
# inside a restricted area @s can't enter. Prints its own error messages.
# Returns 1 if the teleport may go ahead, 0 otherwise.
# Context: as/at the travelling player.

data remove storage mart:tmp dest
execute if score $act mt.tmp matches 4 run return 1
execute if score $act mt.tmp matches 1 run function mart_tp:move/resolve_player
execute if score $act mt.tmp matches 2 run function mart_tp:move/resolve_home
execute if score $act mt.tmp matches 3 run function mart_tp:move/resolve_warp
execute if score $act mt.tmp matches 5 run function mart_tp:move/resolve_back
execute if score $act mt.tmp matches 6 run function mart_tp:move/resolve_spawn
execute unless data storage mart:tmp dest.dim run return 0

scoreboard players set $blocked mt.tmp 0
execute if score #on.area mt.cfg matches 1 store result score $blocked mt.tmp run function mart_area:api/blocked_dest
execute if score $blocked mt.tmp matches 1 run return run function mart_tp:move/blocked_msg
# Not onto land that keeps the traveller out.
execute if score #on.claim mt.cfg matches 1 if function mart_claim:api/entry_blocked_dest run return run function mart_claim:api/entry_blocked_msg
return 1
