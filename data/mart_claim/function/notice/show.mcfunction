# mart_claim:notice/show
# Notices about your land, kinds 100-199. Macro args: k, a, b.
#   101 rules for all your land changed by staff     102 rules of chunk a, b changed
#   103 explosions switched (a = 1 allowed)            104 chunk a, b unclaimed by staff
#   105 all your land removed by staff                 106 your land moved to another player
#   107 you were given a chunks of land            110 removed from your team (a kept, b unclaimed)
#   111 your team was disbanded (a kept, b lost)

$scoreboard players set $k mt.tmp $(k)
execute if score $k mt.tmp matches 101 run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"A moderator changed the visitor rules for all your land.","color":"yellow"}]
$execute if score $k mt.tmp matches 102 run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"A moderator changed the visitor rules of your chunk $(a), $(b).","color":"yellow"}]
execute if score $k mt.tmp matches 103 run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"A moderator changed whether explosions can hurt your land.","color":"yellow"}]
$execute if score $k mt.tmp matches 104 run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"A moderator unclaimed your chunk $(a), $(b).","color":"red"}]
execute if score $k mt.tmp matches 105 run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Staff removed all of your land.","color":"red"}]
execute if score $k mt.tmp matches 106 run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Staff moved all of your land to another player.","color":"red"}]
$execute if score $k mt.tmp matches 110 run tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"You were removed from your team. You kept $(a) chunk(s) as your own land; $(b) over your own allowance were unclaimed.","color":"red"}]
$execute if score $k mt.tmp matches 111 run tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"Your team was disbanded. You kept $(a) chunk(s) of land; $(b) over your own allowance were unclaimed.","color":"yellow"}]
$execute if score $k mt.tmp matches 107 run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Staff gave you $(a) chunk(s) of land.","color":"green"}]
# Team over its land pool (team/over_*): 112 newest claims removed (a), 113 grace
# period started (a over, b hours), 114 back within the pool, 115 one hour left.
$execute if score $k mt.tmp matches 112 run tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"Your team stayed over its land limit, so its $(a) newest chunk(s) were unclaimed.","color":"red"}]
$execute if score $k mt.tmp matches 113 run tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"Your team now has $(a) more chunk(s) than its members' allowance covers. Within $(b) hours of server time, buy more chunks, invite someone or unclaim some, or the team's newest claims will be unclaimed.","color":"yellow"}]
execute if score $k mt.tmp matches 114 run tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"Your team is back within its land limit. Nothing will be unclaimed.","color":"green"}]
execute if score $k mt.tmp matches 115 run tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"About an hour left: your team is still over its land limit. ","color":"yellow"},{"text":"[Team]","color":"white","clickEvent":{"action":"run_command","value":"/trigger team"}}]
