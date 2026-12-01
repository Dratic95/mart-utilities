# mart_tp:warmup/cancel_moved

function mart_tp:warmup/stop
title @s actionbar ""
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"You moved, so the teleport was cancelled.","color":"red"}]
