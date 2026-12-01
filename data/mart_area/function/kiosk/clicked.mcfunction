# A kiosk was right-clicked ($aid). Orphans clean themselves up.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:util/load
execute if score $ok mt.tmp matches 1 unless data storage mart:tmp ar{status:1} run scoreboard players set $ok mt.tmp 0
execute if score $ok mt.tmp matches 0 run function mart_area:kiosk/remove
execute if score $ok mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"This kiosk is no longer in use and has been cleared away.","color":"gray"}]
function mart_area:pass/view
