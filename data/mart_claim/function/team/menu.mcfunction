# mart_claim:team/menu
# -----------------------------------------------------------------------------
# The team menu: members and roles, the land pool and what @s may do.
# Without a team: create one, or answer a pending invite.
# -----------------------------------------------------------------------------

function mart_claim:team/my
execute unless score $tmy mt.tmp matches 1000001.. run return run function mart_claim:team/menu_none
data modify storage mart:tmp tm set value {}
execute store result storage mart:tmp tm.t int 1 run scoreboard players get $tmy mt.tmp
function mart_claim:team/load with storage mart:tmp tm
scoreboard players operation $own mt.tmp = $tmy mt.tmp
function mart_claim:util/stats
execute store result score $tn mt.tmp run data get storage mart:tmp team.m
function mart_claim:team/menu_head with storage mart:tmp team
tellraw @s ["",{"text":"  Team land: ","color":"gray"},{"score":{"name":"$n","objective":"mt.tmp"},"color":"white"},{"text":" of ","color":"gray"},{"score":{"name":"$al","objective":"mt.tmp"},"color":"white"},{"text":" chunks claimed","color":"gray","hoverEvent":{"action":"show_text","contents":"Every member's chunks added together"}}]
execute if score $n mt.tmp > $al mt.tmp run function mart_claim:team/over_menu with storage mart:tmp tm
scoreboard players operation $vrole mt.tmp = $trole mt.tmp
scoreboard players operation $vme mt.tmp = @s mt.id
data modify storage mart:tmp tr set from storage mart:tmp team.m
execute if data storage mart:tmp tr[0] run function mart_claim:team/row_step
execute if score $vrole mt.tmp matches 1.. run tellraw @s ["",{"text":"  "},{"text":"[Invite someone]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 70200000"},"hoverEvent":{"action":"show_text","contents":"Pick a player who is online and not in a team"}},{"text":" "},{"text":"[Land rules]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.click set 71500000"},"hoverEvent":{"action":"show_text","contents":"What visitors may do on the team's land"}},{"text":" "},{"text":"[Trust]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.click set 71600000"},"hoverEvent":{"action":"show_text","contents":"Players who may do more on the team's land"}}]
tellraw @s ["",{"text":"  "},{"text":"[Land & map]","color":"white","clickEvent":{"action":"run_command","value":"/trigger claims"}},{"text":" "},{"text":"[Leave team]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 70500000"},"hoverEvent":{"action":"show_text","contents":"The chunks you claimed are unclaimed when you leave"}}]
execute if score $vrole mt.tmp matches 2 run tellraw @s ["",{"text":"  "},{"text":"[Disband team]","color":"dark_red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 71300000"},"hoverEvent":{"action":"show_text","contents":"Everyone gets back the chunks they claimed (as far as their own allowance goes)"}}]
