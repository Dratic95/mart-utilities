# mart_claim:team/route
# Team clicks (700-799). Input: $act, $arg. Every action checks the clicker's
# team and role again; the arguments are only requests.

execute if score $act mt.tmp matches 700 run return run function mart_claim:team/menu
execute if score $act mt.tmp matches 701 run return run function mart_claim:team/create
execute if score $act mt.tmp matches 702 run return run function mart_claim:team/invite
execute if score $act mt.tmp matches 703 run return run function mart_claim:team/accept
execute if score $act mt.tmp matches 704 run return run function mart_claim:team/decline
execute if score $act mt.tmp matches 705 run return run function mart_claim:team/leave_ask
execute if score $act mt.tmp matches 706 run return run function mart_claim:team/leave
execute if score $act mt.tmp matches 707 run return run function mart_claim:team/kick_ask
execute if score $act mt.tmp matches 708 run return run function mart_claim:team/kick
execute if score $act mt.tmp matches 709 run return run function mart_claim:team/promote
execute if score $act mt.tmp matches 710 run return run function mart_claim:team/demote
execute if score $act mt.tmp matches 711 run return run function mart_claim:team/lead_ask
execute if score $act mt.tmp matches 712 run return run function mart_claim:team/lead
execute if score $act mt.tmp matches 713 run return run function mart_claim:team/disband_ask
execute if score $act mt.tmp matches 714 run return run function mart_claim:team/disband
execute if score $act mt.tmp matches 715 run return run function mart_claim:team/land_rules
execute if score $act mt.tmp matches 716 run return run function mart_claim:team/land_trust
function mart:util/stale
