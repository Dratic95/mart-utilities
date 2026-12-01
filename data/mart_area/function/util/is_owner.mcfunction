# Returns 1 if @s owns the loaded area (mart:tmp ar).
execute store result score $ao mt.tmp run data get storage mart:tmp ar.owner
execute if score $ao mt.tmp = @s mt.id run return 1
return 0
