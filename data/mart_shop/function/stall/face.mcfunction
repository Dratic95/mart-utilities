# mart_shop:stall/face
# Run as a stall's item display made before stalls faced the player: turns the
# item half a turn so its front faces the viewer (see stall/spawn), once.

data modify entity @s transformation.left_rotation set value [0f,1f,0f,0f]
tag @s add mt.face
