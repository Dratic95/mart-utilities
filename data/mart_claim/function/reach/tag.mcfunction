# mt.cl_mod marks players who carry at least one claim modifier.
tag @s remove mt.cl_mod
execute if score @s mt.cl_ab matches ..4 run tag @s add mt.cl_mod
execute if score @s mt.cl_ae matches ..2 run tag @s add mt.cl_mod
execute if score @s mt.cl_ak matches 0 run tag @s add mt.cl_mod
