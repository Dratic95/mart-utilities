# mart:loop/second
# -----------------------------------------------------------------------------
# Runs every 20 ticks and reschedules itself. Home of all "slow" upkeep so the
# per-tick function stays cheap.
# -----------------------------------------------------------------------------

schedule function mart:loop/second 20t replace

# Reset negative trigger values and re-enable every trigger, so nobody can
# lock themselves out with "/trigger x set 0" or a negative number.
function mart:trigger/hygiene

# Module upkeep
function mart_tp:second
execute if score #on.area mt.cfg matches 1 run function mart_area:near/second
execute unless score #on.area mt.cfg matches 1 run function mart_area:off
execute if score #on.claim mt.cfg matches 1 run function mart_claim:second
execute unless score #on.claim mt.cfg matches 1 run function mart_claim:off
# Stalls made by older versions show the back of their item: turn them round
# as they load (one cheap entity check per second; a no-op once all are done).
execute as @e[type=item_display,tag=mt.stall_item,tag=!mt.face] run function mart_shop:stall/face
