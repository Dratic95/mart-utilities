# mart:player/register
# Brand-new player: hand out the next id and create their registry record and
# bank account (balances live on the fake holder #<id>, so they keep working
# while the player is offline and survive name changes).
# Context: as the player. Input: mart:tmp args.uuid, mart:tmp probe.

execute store result score @s mt.id run data get storage mart:players next_id
scoreboard players operation $next mt.tmp = @s mt.id
scoreboard players add $next mt.tmp 1
execute store result storage mart:players next_id int 1 run scoreboard players get $next mt.tmp

data modify storage mart:tmp rec set value {name:"Unknown",safe:0b,income:0,notes:[]}
execute store result storage mart:tmp rec.id int 1 run scoreboard players get @s mt.id
data modify storage mart:tmp rec.uuid set from storage mart:tmp args.uuid
execute if data storage mart:tmp probe.name run data modify storage mart:tmp rec.name set from storage mart:tmp probe.name
execute if data storage mart:tmp probe.name run data modify storage mart:tmp rec.safe set from storage mart:tmp probe.safe
data modify storage mart:players list append from storage mart:tmp rec

function mart:player/open_account with storage mart:tmp rec
