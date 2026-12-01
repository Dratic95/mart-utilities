# mart_claim:mod/stop - back to managing your own (or your team's) land.
function mart_claim:util/as_default
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Stopped moderating.","color":"gray"}]
