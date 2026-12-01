# Macro args: o (the leaving member). Their own land count to start from, and
# their own land rules for the chunks they get back (team/leave_apply).
$execute store result score $kept mt.tmp run data get storage mart_claim:data owners."$(o)".n
scoreboard players operation $kbase mt.tmp = $kept mt.tmp
$function mart_claim:util/owner_rules {o:$(o)}
data modify storage mart:tmp dne set value 0b
$function mart_claim:team/owner_ne {o:$(o)}
