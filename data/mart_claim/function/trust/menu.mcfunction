# mart_claim:trust/menu
# Trusted players of the land @s manages, with their rights. Context: as the player.

execute unless function mart_claim:trust/allowed run return 0
data modify storage mart:tmp tl set value []
function mart_claim:trust/load with storage mart:tmp cw
execute store result score $tn mt.tmp run data get storage mart:tmp tl
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Trusted players (","color":"white"},{"score":{"name":"$tn","objective":"mt.tmp"},"color":"white"},{"text":" of ","color":"white"},{"score":{"name":"#cl.trust","objective":"mt.cfg"},"color":"white"},{"text":")","color":"white"},{"text":"  They get these rights on all of this land, on top of what visitors get.","color":"gray"}]
execute unless data storage mart:tmp tl[0] run tellraw @s ["",{"text":"  Nobody yet.","color":"dark_gray"}]
execute if data storage mart:tmp tl[0] run function mart_claim:trust/row_step
tellraw @s ["",{"text":"  "},{"text":"[Trust someone]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 62100000"},"hoverEvent":{"action":"show_text","contents":"Pick a player who is online. Trusting a neighbour also lets them claim next to you."}},{"text":" "},{"text":"[Back]","color":"white","clickEvent":{"action":"run_command","value":"/trigger mt.click set 60000000"}}]
