# mart:player/restore
# Known UUID: give the player their old id back and refresh the stored name.
# Context: as the player. Input: mart:tmp rec, mart:tmp probe.

execute store result score @s mt.id run data get storage mart:tmp rec.id

data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.id int 1 run scoreboard players get @s mt.id
function mart:player/update_name with storage mart:tmp args
