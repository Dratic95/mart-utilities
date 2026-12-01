# mart_claim:click/route
# Routes land clicks (600-699). Input: $act, $arg. Every action re-checks
# who may do it; the arguments are only requests.

execute if score $act mt.tmp matches 600 run return run function mart_claim:menu/main
execute if score $act mt.tmp matches 601 run return run function mart_claim:claim/click
execute if score $act mt.tmp matches 602 run return run function mart_claim:unclaim/click
execute if score $act mt.tmp matches 603 run return run function mart_claim:map/pick
execute if score $act mt.tmp matches 604 run return run function mart_claim:rules/chunk_view
execute if score $act mt.tmp matches 605 run return run function mart_claim:rules/chunk_blocks
execute if score $act mt.tmp matches 606 run return run function mart_claim:rules/chunk_entities
execute if score $act mt.tmp matches 607 run return run function mart_claim:rules/chunk_reset
execute if score $act mt.tmp matches 608 run return run function mart_claim:rules/chunk_entry
execute if score $act mt.tmp matches 610 run return run function mart_claim:buy/menu
execute if score $act mt.tmp matches 611 run return run function mart_claim:buy/click
execute if score $act mt.tmp matches 612 run return run function mart_claim:buy/ask
execute if score $act mt.tmp matches 620 run return run function mart_claim:trust/menu
execute if score $act mt.tmp matches 621 run return run function mart_claim:trust/pick
execute if score $act mt.tmp matches 622 run return run function mart_claim:trust/set_blocks
execute if score $act mt.tmp matches 623 run return run function mart_claim:trust/set_entities
execute if score $act mt.tmp matches 624 run return run function mart_claim:trust/remove
execute if score $act mt.tmp matches 630 run return run function mart_claim:rules/land_view
execute if score $act mt.tmp matches 631 run return run function mart_claim:rules/land_blocks
execute if score $act mt.tmp matches 632 run return run function mart_claim:rules/land_entities
execute if score $act mt.tmp matches 633 run return run function mart_claim:rules/land_explosions
execute if score $act mt.tmp matches 634 run return run function mart_claim:rules/land_entry
execute if score $act mt.tmp matches 640 run return run function mart_claim:view/click
execute if score $act mt.tmp matches 650 run return run function mart_claim:border/toggle
execute if score $act mt.tmp matches 645 run return run function mart_claim:mod/start
execute if score $act mt.tmp matches 646 run return run function mart_claim:mod/stop
function mart:util/stale
