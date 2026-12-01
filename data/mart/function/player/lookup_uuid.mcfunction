# mart:player/lookup_uuid
# Finds the registry record for a UUID and copies it to mart:tmp rec.
# Macro args: uuid (int array, inserted as [I;a,b,c,d] - numbers only).
# Returns 1 if found, 0 otherwise.

$execute unless data storage mart:players list[{uuid:$(uuid)}] run return 0
$data modify storage mart:tmp rec set from storage mart:players list[{uuid:$(uuid)}]
return 1
