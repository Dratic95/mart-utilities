# Macro args: id, owner (the area). Tells online moderators and admins
# (review fix, teams loop 2). Admins without mt.mod can't open the review
# list, so they get no [Review] button (review fix, teams loop 3).
$tellraw @a[tag=mt.mod] ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Area #$(id) of ","color":"yellow"},{"nbt":"list[{id:$(owner)}].name","storage":"mart:players","color":"white"},{"text":" now covers land that belongs to someone else (a team change). ","color":"yellow"},{"text":"[Review]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger areareview set $(id)"}}]
$tellraw @a[tag=mt.admin,tag=!mt.mod] ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Area #$(id) of ","color":"yellow"},{"nbt":"list[{id:$(owner)}].name","storage":"mart:players","color":"white"},{"text":" now covers land that belongs to someone else (a team change). ","color":"yellow"}]
