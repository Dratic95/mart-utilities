# mart_shop:stall/remove
# Removes every loaded entity belonging to stall $sid.

execute as @e[type=#mart:stall_parts,tag=mt.stall] if score @s mt.sid = $sid mt.tmp run kill @s
