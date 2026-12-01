# mart_tp:move/blocked_msg
# Returns 0 so callers can "return run" it from a check.

tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"That spot is inside a restricted area you don't have a pass for.","color":"red"}]
return 0
