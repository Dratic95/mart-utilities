# mart:player/reset_state
# Clears per-session state (open menus, number prompts, requests, warmups,
# area caches) so nothing stale survives a logout. Cooldowns are kept on
# purpose so relogging can't skip them.
# Context: as the player.

scoreboard players reset @s mt.await
scoreboard players reset @s mt.ctx_shop
scoreboard players reset @s mt.ctx_item
scoreboard players reset @s mt.ctx_area
scoreboard players reset @s mt.ctx_player
scoreboard players reset @s mt.ctx_qty
scoreboard players reset @s mt.ctx_period
function mart:player/forget_prices

scoreboard players reset @s mt.page
# Logged out with a pearl in flight: no pearl lock left behind.
execute if entity @s[tag=mt.pl_lock] run function mart:player/pearl_unlock
scoreboard players reset @s mt.pl_win
# A baltop request from an earlier session is not shown later.
tag @s remove mt.bt_wait

function mart_tp:reset_player
function mart_deals:reset_player
function mart_area:reset_player
function mart_claim:reset_player
