# mart_area:kiosk/place
# Puts the pass kiosk for @s's current area on the spot in front of them.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:manage/load_owned
execute if score $ok mt.tmp matches 0 run return 0
execute rotated ~ 0 positioned ^ ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function mart_area:kiosk/place_at
