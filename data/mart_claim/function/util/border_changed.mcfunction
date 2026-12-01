# The border strip setting changed: drop every cached fence.
scoreboard players operation #cl.border_seen mt.tmp = #cl.border mt.cfg
scoreboard players reset @a mt.cl_bx
