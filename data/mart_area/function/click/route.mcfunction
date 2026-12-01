# mart_area:click/route
# Routes area (400-499) and moderation (500-599) clicks. Input: $act, $arg.

scoreboard players operation $aid mt.tmp = $arg mt.tmp
execute if score $act mt.tmp matches 400 run return run function mart_area:menu
execute if score $act mt.tmp matches 401 run return run function mart_area:request/submit
execute if score $act mt.tmp matches 402 run return run function mart_area:request/cancel
execute if score $act mt.tmp matches 403 run return run function mart_area:manage/open
execute if score $act mt.tmp matches 404 run return run function mart_area:manage/ask_price
execute if score $act mt.tmp matches 405 run return run function mart_area:kiosk/place
execute if score $act mt.tmp matches 406 run return run function mart_area:manage/price_off
execute if score $act mt.tmp matches 407 run return run function mart_area:manage/delete_ask
execute if score $act mt.tmp matches 408 run return run function mart_area:manage/delete
# The argument of 409 / 500 is the page (0 = first).
execute if score $act mt.tmp matches 409 run scoreboard players operation $lpage mt.tmp = $arg mt.tmp
execute if score $act mt.tmp matches 409 run return run function mart_area:manage/holders_page
execute if score $act mt.tmp matches 410 run return run function mart_area:pass/view
execute if score $act mt.tmp matches 411 run return run function mart_area:pass/buy
execute if score $act mt.tmp matches 412 run return run function mart_area:manage/pass_blocks
execute if score $act mt.tmp matches 413 run return run function mart_area:manage/pass_entities

# Moderation: every action re-checks the mt.mod tag.
execute if score $act mt.tmp matches 500..599 unless entity @s[tag=mt.mod] run return run function mart:util/no_permission
execute if score $act mt.tmp matches 500 run scoreboard players operation $lpage mt.tmp = $arg mt.tmp
execute if score $act mt.tmp matches 500 run return run function mart_area:mod/queue_page
execute if score $act mt.tmp matches 501 run return run function mart_area:mod/preview
execute if score $act mt.tmp matches 502 run return run function mart_area:mod/approve
execute if score $act mt.tmp matches 503 run return run function mart_area:mod/deny_ask
execute if score $act mt.tmp matches 504 run return run function mart_area:mod/deny
execute if score $act mt.tmp matches 510 run return run function mart_area:mod/remove_ask
execute if score $act mt.tmp matches 511 run return run function mart_area:mod/remove
function mart:util/stale
