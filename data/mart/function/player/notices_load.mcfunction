# mart:player/notices_load
# Moves the player's queued notices and offline income into scratch storage.
# Macro args: id (int).

$data modify storage mart:tmp notes set from storage mart:players list[{id:$(id)}].notes
$data modify storage mart:players list[{id:$(id)}].notes set value []
$execute store result score $income mt.tmp run data get storage mart:players list[{id:$(id)}].income
$data modify storage mart:players list[{id:$(id)}].income set value 0
