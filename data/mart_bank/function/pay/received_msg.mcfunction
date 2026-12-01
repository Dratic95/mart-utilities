# Context: as/at the recipient. Input: $amt. The payer is tagged mt.payer.
tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"You received ","color":"gray"},{"score":{"name":"$amt","objective":"mt.tmp"},"color":"yellow"},{"text":" MB from ","color":"gray"},{"selector":"@a[tag=mt.payer,limit=1]","color":"white"},{"text":".","color":"gray"}]
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.6 1.4
