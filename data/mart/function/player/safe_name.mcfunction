# mart:player/safe_name
# Sets probe.safe = 1b only if probe.name is 1-16 characters from the charset
# in mart:const chars. Offline-mode servers allow odd names, and a "safe" name
# is the only kind ever placed inside a command or JSON text by a macro.

execute store result score $len mt.tmp run data get storage mart:tmp probe.name
execute unless score $len mt.tmp matches 1..16 run return 0

data modify storage mart:tmp sc set value {i:0,j:1}
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart:player/safe_step with storage mart:tmp sc
execute if score $ok mt.tmp matches 1 run data modify storage mart:tmp probe.safe set value 1b
data remove storage mart:tmp sc
