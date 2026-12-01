# Counts each player's ender pearls in flight (mt.a_pc) and starts the
# sudden-arrival window for anyone who has fewer than last tick (a landing).
execute as @a[scores={mt.a_pc=1..}] run scoreboard players operation @s mt.a_pp = @s mt.a_pc
scoreboard players reset @a[scores={mt.a_pc=1..}] mt.a_pc
execute as @e[type=ender_pearl] on origin if entity @s[type=player] run scoreboard players add @s mt.a_pc 1
execute as @a[scores={mt.a_pp=1..}] unless score @s mt.a_pc >= @s mt.a_pp run scoreboard players set @s mt.a_force 60
scoreboard players reset @a[scores={mt.a_pp=1..}] mt.a_pp
