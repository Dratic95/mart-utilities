# $dc = 1 overworld, 2 nether, 3 end, 0 anything else (current dimension).
scoreboard players set $dc mt.tmp 0
execute if dimension minecraft:overworld run scoreboard players set $dc mt.tmp 1
execute if dimension minecraft:the_nether run scoreboard players set $dc mt.tmp 2
execute if dimension minecraft:the_end run scoreboard players set $dc mt.tmp 3
