# Macro args: id. $ao = owner of area id.
$execute store result score $ao mt.tmp run data get storage mart_area:data areas[{id:$(id)}].owner
