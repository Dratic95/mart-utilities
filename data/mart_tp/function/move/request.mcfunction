# mart_tp:move/request
# -----------------------------------------------------------------------------
# Single entry point for every teleport. Checks the destination right away
# (so the player gets instant feedback), then teleports now or starts the
# warmup. The destination is checked again when a warmup finishes.
# Input: $act (1 = to player $arg, 2 = home slot $arg, 3 = warp id $arg,
#        4 = random teleport, 5 = /back, 6 = /spawn), $arg.
# Context: as/at the player who will travel.
# -----------------------------------------------------------------------------

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_tp:move/resolve
execute if score $ok mt.tmp matches 0 run return 0

execute if score #tp.warmup mt.cfg matches 1.. run return run function mart_tp:warmup/begin
function mart_tp:move/perform
