# mart_claim:enforce/fence
# -----------------------------------------------------------------------------
# Cuts reach so it ends before any neighbouring chunk where @s has fewer
# rights. Distances are whole blocks from @s's block to that chunk's edge, so
# the real distance is always at least this much (corners use the larger of
# the two, which is still no more than the real distance). In the wilderness
# the border strip comes off block reach as well.
# Input: $bx $bz $lx $lz, the neighbour flags. In/out: $rb, $re.
# Entity distances are one block shorter (hitboxes stick out).
# -----------------------------------------------------------------------------

# Same block as last time: the cached result still holds.
execute if score @s mt.cl_bx = $bx mt.tmp if score @s mt.cl_bz = $bz mt.tmp run return run function mart_claim:enforce/fence_use
scoreboard players operation @s mt.cl_bx = $bx mt.tmp
scoreboard players operation @s mt.cl_bz = $bz mt.tmp

#> Distance to each edge, and to each corner
scoreboard players operation $dw mt.tmp = $lx mt.tmp
scoreboard players set $de mt.tmp 15
scoreboard players operation $de mt.tmp -= $lx mt.tmp
scoreboard players operation $dn mt.tmp = $lz mt.tmp
scoreboard players set $ds mt.tmp 15
scoreboard players operation $ds mt.tmp -= $lz mt.tmp
scoreboard players operation $dnw mt.tmp = $dn mt.tmp
scoreboard players operation $dnw mt.tmp > $dw mt.tmp
scoreboard players operation $dne mt.tmp = $dn mt.tmp
scoreboard players operation $dne mt.tmp > $de mt.tmp
scoreboard players operation $dsw mt.tmp = $ds mt.tmp
scoreboard players operation $dsw mt.tmp > $dw mt.tmp
scoreboard players operation $dse mt.tmp = $ds mt.tmp
scoreboard players operation $dse mt.tmp > $de mt.tmp

#> Nearest lower chunk for blocks (flag 1 or 3) and for entities (flag 2 or 3)
scoreboard players set $fb mt.tmp 99
scoreboard players set $fe mt.tmp 99
execute if score @s mt.cl_w matches 1 run scoreboard players operation $fb mt.tmp < $dw mt.tmp
execute if score @s mt.cl_w matches 3 run scoreboard players operation $fb mt.tmp < $dw mt.tmp
execute if score @s mt.cl_w matches 2.. run scoreboard players operation $fe mt.tmp < $dw mt.tmp
execute if score @s mt.cl_e matches 1 run scoreboard players operation $fb mt.tmp < $de mt.tmp
execute if score @s mt.cl_e matches 3 run scoreboard players operation $fb mt.tmp < $de mt.tmp
execute if score @s mt.cl_e matches 2.. run scoreboard players operation $fe mt.tmp < $de mt.tmp
execute if score @s mt.cl_n matches 1 run scoreboard players operation $fb mt.tmp < $dn mt.tmp
execute if score @s mt.cl_n matches 3 run scoreboard players operation $fb mt.tmp < $dn mt.tmp
execute if score @s mt.cl_n matches 2.. run scoreboard players operation $fe mt.tmp < $dn mt.tmp
execute if score @s mt.cl_s matches 1 run scoreboard players operation $fb mt.tmp < $ds mt.tmp
execute if score @s mt.cl_s matches 3 run scoreboard players operation $fb mt.tmp < $ds mt.tmp
execute if score @s mt.cl_s matches 2.. run scoreboard players operation $fe mt.tmp < $ds mt.tmp
execute if score @s mt.cl_nw matches 1 run scoreboard players operation $fb mt.tmp < $dnw mt.tmp
execute if score @s mt.cl_nw matches 3 run scoreboard players operation $fb mt.tmp < $dnw mt.tmp
execute if score @s mt.cl_nw matches 2.. run scoreboard players operation $fe mt.tmp < $dnw mt.tmp
execute if score @s mt.cl_ne matches 1 run scoreboard players operation $fb mt.tmp < $dne mt.tmp
execute if score @s mt.cl_ne matches 3 run scoreboard players operation $fb mt.tmp < $dne mt.tmp
execute if score @s mt.cl_ne matches 2.. run scoreboard players operation $fe mt.tmp < $dne mt.tmp
execute if score @s mt.cl_sw matches 1 run scoreboard players operation $fb mt.tmp < $dsw mt.tmp
execute if score @s mt.cl_sw matches 3 run scoreboard players operation $fb mt.tmp < $dsw mt.tmp
execute if score @s mt.cl_sw matches 2.. run scoreboard players operation $fe mt.tmp < $dsw mt.tmp
execute if score @s mt.cl_se matches 1 run scoreboard players operation $fb mt.tmp < $dse mt.tmp
execute if score @s mt.cl_se matches 3 run scoreboard players operation $fb mt.tmp < $dse mt.tmp
execute if score @s mt.cl_se matches 2.. run scoreboard players operation $fe mt.tmp < $dse mt.tmp

# Strangers in the wilderness keep a strip next to the claim free as well,
# so nothing (lava, fire, TNT) can be placed right against it.
execute if score @s mt.cl_o matches -1 if score $fb mt.tmp matches ..98 run scoreboard players operation $fb mt.tmp -= #cl.border mt.cfg
execute if score $fb mt.tmp matches ..-1 run scoreboard players set $fb mt.tmp 0
# An entity belongs to the chunk its centre is in, but its hitbox can stick
# out up to about a block (review fix, loop 1).
execute if score $fe mt.tmp matches ..98 run scoreboard players remove $fe mt.tmp 1
execute if score $fe mt.tmp matches ..-1 run scoreboard players set $fe mt.tmp 0
scoreboard players operation @s mt.cl_fb = $fb mt.tmp
scoreboard players operation @s mt.cl_fe = $fe mt.tmp
function mart_claim:enforce/fence_use
