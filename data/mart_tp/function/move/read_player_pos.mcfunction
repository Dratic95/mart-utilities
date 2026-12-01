# mart_tp:move/read_player_pos
# Context: as the destination player. Writes mart:tmp dest.{dim,bx,bz}.

data modify storage mart:tmp dest.pos set from entity @s Pos
data modify storage mart:tmp dest.dim set from entity @s Dimension
execute store result storage mart:tmp dest.bx int 1 run data get storage mart:tmp dest.pos[0]
execute store result storage mart:tmp dest.bz int 1 run data get storage mart:tmp dest.pos[2]
