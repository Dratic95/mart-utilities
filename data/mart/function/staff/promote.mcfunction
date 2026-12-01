# mart:staff/promote
# A moderator makes online player $arg a moderator. Every moderator is told.

scoreboard players set $sfound mt.tmp 0
tag @s add mt.promoter
execute as @a[tag=!mt.mod] if score @s mt.id = $arg mt.tmp run function mart:staff/promote_one
tag @s remove mt.promoter
execute if score $sfound mt.tmp matches 0 run tellraw @s ["",{"nbt":"prefix.staff","storage":"mart:const","interpret":true},{"text":"They are offline or already a moderator.","color":"red"}]
