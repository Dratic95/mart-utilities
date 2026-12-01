# mart:player/notice_next
# Shows mart:tmp notes[0], removes it, and repeats until the list is empty.
# Notice kinds 1..99 belong to the area module, 100..199 to land claims.
# Context: as the player.

execute store result score $k mt.tmp run data get storage mart:tmp notes[0].k
execute if score $k mt.tmp matches 1..99 run function mart_area:notice/show with storage mart:tmp notes[0]
execute if score $k mt.tmp matches 100..199 run function mart_claim:notice/show with storage mart:tmp notes[0]
data remove storage mart:tmp notes[0]
execute if data storage mart:tmp notes[0] run function mart:player/notice_next
