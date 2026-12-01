# mart_bank:pay/cancel

scoreboard players reset @s mt.ctx_player
scoreboard players reset @s mt.ctx_qty
tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"Payment cancelled.","color":"gray"}]
