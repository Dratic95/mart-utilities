# mart_claim:enforce/hands
# Use rights: blocks can be used only with nothing placeable in hand, so a
# visitor who may open doors still can't place blocks, lava or fire.
# The off hand may hold a shield or totem (#mart:claim_offhand).

execute if items entity @s weapon.mainhand * run return run function mart_claim:enforce/hands_full
execute if items entity @s weapon.offhand * unless items entity @s weapon.offhand #mart:claim_offhand run function mart_claim:enforce/hands_full
