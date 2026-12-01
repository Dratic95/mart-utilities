# mart_tp:home/bad_slot
# Out-of-range slot number. Returns 0.

tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Home slots go from 1 to ","color":"red"},{"score":{"name":"#tp.homes","objective":"mt.cfg"},"color":"white"},{"text":".","color":"red"}]
return 0
