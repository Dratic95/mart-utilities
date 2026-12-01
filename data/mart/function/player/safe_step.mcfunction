# mart:player/safe_step
# Checks character [i, j) of probe.name, then recurses to the next one.
# Macro args: i, j (ints). Returns 1 when every remaining character is allowed.

$data modify storage mart:tmp sc.c set string storage mart:tmp probe.name $(i) $(j)

# A double quote or a backslash would break the lookup key below: reject both.
data modify storage mart:tmp sc.q set value '"'
execute store success score $diff mt.tmp run data modify storage mart:tmp sc.q set from storage mart:tmp sc.c
execute if score $diff mt.tmp matches 0 run return 0
data modify storage mart:tmp sc.q set value "\\"
execute store success score $diff mt.tmp run data modify storage mart:tmp sc.q set from storage mart:tmp sc.c
execute if score $diff mt.tmp matches 0 run return 0

scoreboard players set $hit mt.tmp 0
execute store result score $hit mt.tmp run function mart:player/safe_char with storage mart:tmp sc
execute if score $hit mt.tmp matches 0 run return 0

# Advance one character, or finish when the whole name was checked.
execute store result score $j mt.tmp run data get storage mart:tmp sc.j
execute if score $j mt.tmp >= $len mt.tmp run return 1
execute store result storage mart:tmp sc.i int 1 run scoreboard players get $j mt.tmp
execute store result storage mart:tmp sc.j int 1 run scoreboard players add $j mt.tmp 1
return run function mart:player/safe_step with storage mart:tmp sc
