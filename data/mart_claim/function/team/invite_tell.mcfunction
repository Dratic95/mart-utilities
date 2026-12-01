# Context: as the invited player.
function mart_claim:team/invite_pending
execute if score $inv mt.tmp matches 1 run function mart_claim:team/invite_line with storage mart:tmp iv
