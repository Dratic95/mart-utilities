# Every 10 ticks: draw the outlines for everyone looking at them.
scoreboard players set #view_t mt.tmp 0
execute as @a[scores={mt.cl_view=1..}] at @s run function mart_claim:view/pulse
