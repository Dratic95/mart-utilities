# mart:staff/pick - online players who aren't moderators yet.
# Clear stray viewer tags first so only this player gets the list (menu privacy check).
tag @a[tag=mt.viewer] remove mt.viewer
tag @s add mt.viewer
tellraw @s ["",{"nbt":"prefix.staff","storage":"mart:const","interpret":true},{"text":"Who should become a moderator?","color":"gray"}]
execute as @a[tag=!mt.viewer,tag=!mt.mod] run function mart:staff/pick_line
execute unless entity @a[tag=!mt.viewer,tag=!mt.mod] run tellraw @s ["",{"text":"  Everyone online is a moderator already.","color":"dark_gray"}]
tag @s remove mt.viewer
