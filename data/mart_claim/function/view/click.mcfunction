# mart_claim:view/click - [Show borders]: claimed chunks around you for 10 s.
scoreboard players set $vt mt.tmp 200
function mart_claim:view/start
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Showing the edges of claimed chunks around you for 10 seconds (only you can see them).","color":"gray"}]
