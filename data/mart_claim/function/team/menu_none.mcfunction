# No team yet: create one, or answer a pending invite.
tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"You're not in a team. ","color":"gray"},{"text":"[Create a team]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 70100000"},"hoverEvent":{"action":"show_text","contents":"Your land becomes the team's land, and your chunks join the team's pool"}}]
function mart_claim:team/invite_pending
execute if score $inv mt.tmp matches 1 run function mart_claim:team/invite_line with storage mart:tmp iv
