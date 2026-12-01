# mart_claim:menu/main
# -----------------------------------------------------------------------------
# The land menu: how much land you have, a map of the chunks around you, the
# chunk you stand in and buttons for everything else.
# Context: as/at the player.
# -----------------------------------------------------------------------------

function mart_claim:util/select_here
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Land","color":"white"}]
execute unless score @s mt.cl_as = @s mt.id unless score @s mt.cl_as = @s mt.team run function mart_claim:mod/banner
scoreboard players operation $own mt.tmp = @s mt.id
execute if score @s mt.team matches 1000001.. run scoreboard players operation $own mt.tmp = @s mt.team
function mart_claim:util/stats
execute if score @s mt.team matches 1000001.. run tellraw @s ["",{"text":"  Team land: ","color":"gray"},{"score":{"name":"$n","objective":"mt.tmp"},"color":"white"},{"text":" of ","color":"gray"},{"score":{"name":"$al","objective":"mt.tmp"},"color":"white"},{"text":" chunks claimed  ","color":"gray"},{"text":"[Team]","color":"dark_aqua","clickEvent":{"action":"run_command","value":"/trigger team"}},{"text":" "},{"text":"[Buy more]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 61000000"},"hoverEvent":{"action":"show_text","contents":"Extra chunks you buy join the team's pool and leave with you"}}]
execute unless score @s mt.team matches 1000001.. run tellraw @s ["",{"text":"  Your land: ","color":"gray"},{"score":{"name":"$n","objective":"mt.tmp"},"color":"white"},{"text":" of ","color":"gray"},{"score":{"name":"$al","objective":"mt.tmp"},"color":"white"},{"text":" chunks claimed  ","color":"gray"},{"text":"[Buy more]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 61000000"},"hoverEvent":{"action":"show_text","contents":"Extra chunks for Mart Bucks"}}]
function mart_claim:map/show
function mart_claim:panel/show
tellraw @s ["",{"text":"  "},{"text":"[Claim here]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 60100000"},"hoverEvent":{"action":"show_text","contents":"Claim the chunk you are standing in"}},{"text":" "},{"text":"[Unclaim here]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 60200000"},"hoverEvent":{"action":"show_text","contents":"Give up the chunk you are standing in"}},{"text":" "},{"text":"[Show borders]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set 64000000"},"hoverEvent":{"action":"show_text","contents":"Particles along the claimed chunks around you for 10 seconds"}},{"text":" "},{"text":"[Trust]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.click set 62000000"},"hoverEvent":{"action":"show_text","contents":"Players who may do more on all your land"}},{"text":" "},{"text":"[Land rules]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.click set 63000000"},"hoverEvent":{"action":"show_text","contents":"What visitors may do on your land, and explosions"}},{"text":" "},{"text":"[Border particles]","color":"gray","clickEvent":{"action":"run_command","value":"/trigger mt.click set 65000000"},"hoverEvent":{"action":"show_text","contents":"Switch the green and red border particles off or on for yourself"}}]
