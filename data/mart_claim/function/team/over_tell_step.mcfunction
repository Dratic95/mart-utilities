# One member of mart:tmp otm for team/over_tell.
data modify storage mart:tmp nt.p set from storage mart:tmp otm[0].p
execute store result score $otp mt.tmp run data get storage mart:tmp otm[0].p
scoreboard players set $kon mt.tmp 0
execute as @a if score @s mt.id = $otp mt.tmp run scoreboard players set $kon mt.tmp 1
execute as @a if score @s mt.id = $otp mt.tmp run function mart_claim:notice/show with storage mart:tmp nt
execute if score $kon mt.tmp matches 0 if score $oq mt.tmp matches 1 run function mart:player/queue_notice with storage mart:tmp nt
data remove storage mart:tmp otm[0]
execute if data storage mart:tmp otm[0] run function mart_claim:team/over_tell_step
