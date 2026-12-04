# mart:player/forget_prices
# Forgets the prices @s was last shown (shop listing, admin buy-back, area
# passes). Called whenever the shop, listing or area in context changes, so an
# old price can never be matched against a different item or area.
# Context: as the player.

scoreboard players reset @s mt.ctx_price
scoreboard players reset @s mt.ctx_bb
scoreboard players reset @s mt.ctx_per
scoreboard players reset @s mt.ctx_pp1
scoreboard players reset @s mt.ctx_pp2
scoreboard players reset @s mt.ctx_pp3
