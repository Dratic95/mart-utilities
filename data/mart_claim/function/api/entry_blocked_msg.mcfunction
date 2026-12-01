# Returns 0 so callers can "return run" it from a check.
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"That spot is on private land you aren't allowed into.","color":"red"}]
return 0
