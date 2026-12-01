# Macro args: owner. Uses the owner's name only if it is marked safe.
$execute if data storage mart:players list[{id:$(owner),safe:1b}] run data modify storage mart:tmp lb.name set from storage mart:players list[{id:$(owner)}].name
$execute if data storage mart:players list[{id:$(owner),safe:1b}] run data modify storage mart:tmp lb.kind set value 1
