# mart_tp:request/displace
# A newer request is replacing an older one held by @s: tell the older
# sender so they aren't left waiting. (Review fix, loop 1.)
# Context: as the target. The new sender is tagged mt.req, the target mt.tgt.

scoreboard players operation $old mt.tmp = @s mt.tp_from
scoreboard players operation $tgt_id mt.tmp = @s mt.id
execute as @a if score @s mt.id = $old mt.tmp if score @s mt.tp_sent = $tgt_id mt.tmp run function mart_tp:request/displaced_sender
