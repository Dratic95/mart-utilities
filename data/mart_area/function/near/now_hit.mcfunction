# Macro args: an index entry the player is near.
tag @a[tag=mt.a_now] add mt.near
$execute unless data storage mart_area:data hot[{id:$(id)}] run data modify storage mart_area:data hot append from storage mart:tmp nn[0]
