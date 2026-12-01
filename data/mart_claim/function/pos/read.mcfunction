# Context: as the probe marker, summoned at the position being read.
execute store result score $bx mt.tmp run data get entity @s Pos[0]
execute store result score $bz mt.tmp run data get entity @s Pos[2]
execute store result score $by mt.tmp run data get entity @s Pos[1]
scoreboard players set $pr mt.tmp 1
kill @s
