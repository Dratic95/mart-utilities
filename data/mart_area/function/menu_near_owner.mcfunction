# Macro args: id. Review fix: the row showed the owner's id; fetch it so the
# name can be looked up in the registry.
$data modify storage mart:tmp line.owner set from storage mart_area:data areas[{id:$(id)}].owner
