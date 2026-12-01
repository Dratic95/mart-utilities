# mart_tp:second
# Once-a-second upkeep: expire old requests, drop requests whose other side
# logged off, and clean up warmup anchors left behind by players who logged
# out mid-warmup.

execute as @a[scores={mt.tp_from=1..}] if score @s mt.tp_until <= #now mt.tmp run function mart_tp:request/expire
execute as @a[scores={mt.tp_from=1..}] run function mart_tp:request/check_sender
execute as @a[scores={mt.tp_sent=1..}] run function mart_tp:request/check_target

scoreboard players remove @e[type=marker,tag=mt.anchor] mt.warm 20
kill @e[type=marker,tag=mt.anchor,scores={mt.warm=..0}]
