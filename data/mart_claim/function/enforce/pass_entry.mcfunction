# 1 if @s stands inside an area of this land's owner that they have access to
# (they may be there even when the land keeps visitors out).
execute unless entity @s[tag=mt.cl_inpass] run return 0
execute if score @s mt.cl_po = @s mt.cl_o run return 1
return 0
