# mart:event/interact
# -----------------------------------------------------------------------------
# Advancement reward for right-clicking any interaction entity tagged
# mt.hitbox (shop stalls, area kiosks). Finds the exact entity this player
# clicked, clears its click record so it can never be matched twice, and
# hands over to the module that owns it.
# Context: as/at the player.
# -----------------------------------------------------------------------------

advancement revoke @s only mart:interact

tag @s add mt.clicker
execute as @e[type=interaction,tag=mt.hitbox,distance=..8] if function mart:event/clicked_by_me run tag @s add mt.clicked
tag @s remove mt.clicker

# Shop stall -> buyer view
scoreboard players set $sid mt.tmp 0
execute as @e[type=interaction,tag=mt.clicked,tag=mt.shop,distance=..8,limit=1,sort=nearest] run scoreboard players operation $sid mt.tmp = @s mt.sid
execute if score $sid mt.tmp matches 1.. unless score #on.shop mt.cfg matches 1 run function mart:util/disabled
execute if score $sid mt.tmp matches 1.. if score #on.shop mt.cfg matches 1 run function mart_shop:customer/open

# Area pass kiosk -> pass prices
scoreboard players set $aid mt.tmp 0
execute as @e[type=interaction,tag=mt.clicked,tag=mt.kiosk,distance=..8,limit=1,sort=nearest] run scoreboard players operation $aid mt.tmp = @s mt.aid
execute if score $aid mt.tmp matches 1.. unless score #on.area mt.cfg matches 1 run function mart:util/disabled
execute if score $aid mt.tmp matches 1.. if score #on.area mt.cfg matches 1 run function mart_area:kiosk/clicked

# Clear the click record on every matched hitbox, then forget them.
execute as @e[type=interaction,tag=mt.clicked,distance=..8] run data remove entity @s interaction
tag @e[type=interaction,tag=mt.clicked,distance=..8] remove mt.clicked
