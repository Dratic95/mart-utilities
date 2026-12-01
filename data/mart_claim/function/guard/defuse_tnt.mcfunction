# Puts out primed TNT (or a lit TNT minecart) next to protected land.
particle minecraft:smoke ~ ~0.5 ~ 0.2 0.2 0.2 0.02 12
playsound minecraft:block.fire.extinguish block @a[distance=..16] ~ ~ ~ 1 1.2
kill @s
