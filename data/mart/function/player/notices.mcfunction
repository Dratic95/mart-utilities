# mart:player/notices
# Shows what happened while the player was away: shop income earned offline
# and any queued notices (area decisions and the like), then clears them.
# Context: as the player.

data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.id int 1 run scoreboard players get @s mt.id
scoreboard players set $income mt.tmp 0
data modify storage mart:tmp notes set value []
function mart:player/notices_load with storage mart:tmp args

execute if score $income mt.tmp matches 1.. run tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"While you were away you received ","color":"gray"},{"score":{"name":"$income","objective":"mt.tmp"},"color":"yellow"},{"text":" MB.","color":"gray"}]
execute if data storage mart:tmp notes[0] run function mart:player/notice_next
data remove storage mart:tmp notes
