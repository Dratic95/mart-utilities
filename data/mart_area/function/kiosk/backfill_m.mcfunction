# Macro args: id. A kiosk whose area is gone gets -2, which no land owner has.
$execute unless data storage mart_area:data areas[{id:$(id)}] run return run scoreboard players set @s mt.owner -2
$execute store result score @s mt.owner run data get storage mart_area:data areas[{id:$(id)}].owner
