# Removes every loaded kiosk entity of area $aid.
execute as @e[type=#mart:stall_parts,tag=mt.kiosk_part] if score @s mt.aid = $aid mt.tmp run kill @s
