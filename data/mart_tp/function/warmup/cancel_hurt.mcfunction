# mart_tp:warmup/cancel_hurt

function mart_tp:warmup/stop
title @s actionbar ""
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"You took damage, so the teleport was cancelled.","color":"red"}]
