# mart:click/decode
# -----------------------------------------------------------------------------
# Every chat-menu button runs /trigger mt.click set <action * 100000 + arg>.
# This splits the value and routes it to the module that owns the action.
# The argument is only a request: every action re-checks it server-side.
# Context: as/at the player.
# -----------------------------------------------------------------------------

scoreboard players operation $code mt.tmp = @s mt.click
scoreboard players set @s mt.click 0
scoreboard players enable @s mt.click

scoreboard players operation $act mt.tmp = $code mt.tmp
scoreboard players operation $act mt.tmp /= #100000 mt.const
scoreboard players operation $arg mt.tmp = $code mt.tmp
scoreboard players operation $arg mt.tmp %= #100000 mt.const

# Teleports: 1-99
execute if score $act mt.tmp matches 1..99 unless score #on.tp mt.cfg matches 1 run return run function mart:util/disabled
execute if score $act mt.tmp matches 1..99 run return run function mart_tp:click/route

# Bank: 100-199
execute if score $act mt.tmp matches 100..199 unless score #on.bank mt.cfg matches 1 run return run function mart:util/disabled
execute if score $act mt.tmp matches 100..199 run return run function mart_bank:click/route

# Shops: 200-299 (buying and paying also need the bank)
execute if score $act mt.tmp matches 200..299 unless score #on.shop mt.cfg matches 1 run return run function mart:util/disabled
execute if score $act mt.tmp matches 200..299 run return run function mart_shop:click/route

# Areas and moderation: 400-599
execute if score $act mt.tmp matches 400..599 unless score #on.area mt.cfg matches 1 run return run function mart:util/disabled
execute if score $act mt.tmp matches 400..599 run return run function mart_area:click/route

# Land claims: 600-699
execute if score $act mt.tmp matches 600..699 unless score #on.claim mt.cfg matches 1 run return run function mart:util/disabled
execute if score $act mt.tmp matches 600..699 run return run function mart_claim:click/route

# Teams: 700-799 (part of land claims)
execute if score $act mt.tmp matches 700..799 unless score #on.claim mt.cfg matches 1 run return run function mart:util/disabled
execute if score $act mt.tmp matches 700..799 run return run function mart_claim:team/route

# Staff tools: 800-899 (moderators only, no module switch)
execute if score $act mt.tmp matches 800..899 run return run function mart:staff/route

# Deals: 300-399 (each target checks its own module switch)
execute if score $act mt.tmp matches 300..399 run return run function mart_deals:click/route

# Review fix: codes outside every module's range used to be ignored silently.
function mart:util/stale
