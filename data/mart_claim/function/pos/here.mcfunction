# mart_claim:pos/here
# -----------------------------------------------------------------------------
# Reads the execution position through a marker that exists for one command
# (far cheaper than reading a player's NBT):
#   $bx $bz  block column      $cx $cz  chunk      $lx $lz  0-15 inside it
#   $dc      1 overworld, 2 nether, 3 end, 0 any other dimension
# Returns 1, or 0 if the position could not be read.
# -----------------------------------------------------------------------------

scoreboard players set $pr mt.tmp 0
execute summon minecraft:marker run function mart_claim:pos/read
execute if score $pr mt.tmp matches 0 run return 0
function mart_area:util/dim_code
# Score division and modulo round down, so negative coordinates work too.
scoreboard players operation $cx mt.tmp = $bx mt.tmp
scoreboard players operation $cx mt.tmp /= #16 mt.const
scoreboard players operation $cz mt.tmp = $bz mt.tmp
scoreboard players operation $cz mt.tmp /= #16 mt.const
scoreboard players operation $lx mt.tmp = $bx mt.tmp
scoreboard players operation $lx mt.tmp %= #16 mt.const
scoreboard players operation $lz mt.tmp = $bz mt.tmp
scoreboard players operation $lz mt.tmp %= #16 mt.const
return 1
