# mart_tp:rtp/fail
# No attempt worked: put the player back exactly where they started.

function mart_tp:rtp/return_origin with storage mart:tmp rtp
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Couldn't find a safe spot this time. Please try again.","color":"red"}]
