# mart_claim:team/invite
# $arg 0: list online players without a team. $arg = a player id: invite them.

function mart_claim:team/my
execute unless score $tmy mt.tmp matches 1000001.. run return run function mart_claim:team/not_in
execute unless score $trole mt.tmp matches 1.. run return run function mart_claim:team/need_officer
execute if score $arg mt.tmp matches 1.. run return run function mart_claim:team/invite_send
# Clear stray viewer tags first so only this player gets the list (menu privacy check).
tag @a[tag=mt.viewer] remove mt.viewer
tag @s add mt.viewer
tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"Who do you want to invite?","color":"gray"}]
scoreboard players set $tlisted mt.tmp 0
execute as @a[tag=!mt.viewer] if function mart_claim:team/no_team run function mart_claim:team/invite_pick_line
execute if score $tlisted mt.tmp matches 0 run tellraw @s ["",{"text":"  Nobody online is free to join.","color":"dark_gray"}]
tag @s remove mt.viewer
