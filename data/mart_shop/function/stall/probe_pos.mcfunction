# mart_shop:stall/probe_pos
# Reads the block coordinates of the execution position into $px/$py/$pz
# (via a marker that exists for a moment), and the dimension of @s.

summon marker ~ ~ ~ {Tags:["mt.probe"]}
execute as @e[type=marker,tag=mt.probe,distance=..0.1,limit=1] run function mart_shop:stall/probe_read
kill @e[type=marker,tag=mt.probe,distance=..0.1]
