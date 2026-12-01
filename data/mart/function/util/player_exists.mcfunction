# mart:util/player_exists
# Macro args: id. Returns 1 if the id is in the player registry.

$execute if data storage mart:players list[{id:$(id)}] run return 1
return 0
