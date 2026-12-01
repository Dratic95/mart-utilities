# mart_tp:load
# Creates the teleport module's scoreboards and storage (idempotent).

#> Player-facing triggers
scoreboard objectives add tpa trigger
scoreboard objectives add tpahere trigger
scoreboard objectives add tpaccept trigger
scoreboard objectives add tpdeny trigger
scoreboard objectives add tpcancel trigger
scoreboard objectives add home trigger
scoreboard objectives add homes trigger
scoreboard objectives add sethome trigger
scoreboard objectives add delhome trigger
scoreboard objectives add warp trigger
scoreboard objectives add warps trigger
scoreboard objectives add rtp trigger
scoreboard objectives add spawn trigger
scoreboard objectives add back trigger

#> Deaths (the death spot becomes the /back location)
scoreboard objectives add mt.deaths deathCount

#> Pending requests (stored on the player who received the request)
scoreboard objectives add mt.tp_from dummy
scoreboard objectives add mt.tp_type dummy
scoreboard objectives add mt.tp_until dummy
#> Outgoing request (stored on the sender) and cooldown end times (gametime)
scoreboard objectives add mt.tp_sent dummy
scoreboard objectives add mt.tp_cd dummy
scoreboard objectives add mt.rtp_cd dummy

#> Warmup
scoreboard objectives add mt.warm dummy
scoreboard objectives add mt.warm_act dummy
scoreboard objectives add mt.warm_arg dummy
scoreboard objectives add mt.hurt minecraft.custom:minecraft.damage_taken

#> Storage
execute unless data storage mart_tp:data homes run data modify storage mart_tp:data homes set value []
execute unless data storage mart_tp:data warps run data modify storage mart_tp:data warps set value []
execute unless data storage mart_tp:data next_warp run data modify storage mart_tp:data next_warp set value 1
execute unless data storage mart_tp:data back run data modify storage mart_tp:data back set value []
