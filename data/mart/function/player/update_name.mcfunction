# mart:player/update_name
# Writes the freshly probed name (and its safe flag) into the registry.
# Macro args: id (int).

$execute if data storage mart:tmp probe.name run data modify storage mart:players list[{id:$(id)}].name set from storage mart:tmp probe.name
$execute if data storage mart:tmp probe.name run data modify storage mart:players list[{id:$(id)}].safe set from storage mart:tmp probe.safe
