# mart_claim:off
# Module switched off: give everyone their reach back and forget the caches,
# so switching it on again starts clean.

execute as @a[tag=mt.cl_mod] run function mart_claim:enforce/release
tag @a[tag=mt.cl_hot] remove mt.cl_hot
tag @a[tag=mt.cl_fence] remove mt.cl_fence
tag @a[tag=mt.cl_inpass] remove mt.cl_inpass
scoreboard players reset @a mt.cl_rev
