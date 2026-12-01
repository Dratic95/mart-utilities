# mart_tp:rtp/roll
# Rolls a target column inside the configured ring around the RTP centre and
# outside restricted areas. Pure score maths, no terrain is loaded here.
# Macro args: rtp_max (from mart:config settings.tp, already clamped).
# Output: $rx, $rz, $rolled (1 = usable roll).

$execute store result score $dx mt.tmp run random value -$(rtp_max)..$(rtp_max)
$execute store result score $dz mt.tmp run random value -$(rtp_max)..$(rtp_max)

# Too close to the centre on both axes: roll again.
scoreboard players operation $ax mt.tmp = $dx mt.tmp
execute if score $ax mt.tmp matches ..-1 run scoreboard players operation $ax mt.tmp *= #-1 mt.const
scoreboard players operation $az mt.tmp = $dz mt.tmp
execute if score $az mt.tmp matches ..-1 run scoreboard players operation $az mt.tmp *= #-1 mt.const
execute if score $ax mt.tmp < #rtp.min mt.cfg if score $az mt.tmp < #rtp.min mt.cfg run return run function mart_tp:rtp/reroll

scoreboard players operation $rx mt.tmp = #rtp.cx mt.cfg
scoreboard players operation $rx mt.tmp += $dx mt.tmp
scoreboard players operation $rz mt.tmp = #rtp.cz mt.cfg
scoreboard players operation $rz mt.tmp += $dz mt.tmp

# Skip columns inside a restricted area before any terrain is generated.
data modify storage mart:tmp dest set value {}
data modify storage mart:tmp dest.dim set from storage mart:tmp rtp.dim
execute store result storage mart:tmp dest.bx int 1 run scoreboard players get $rx mt.tmp
execute store result storage mart:tmp dest.bz int 1 run scoreboard players get $rz mt.tmp
scoreboard players set $blocked mt.tmp 0
execute if score #on.area mt.cfg matches 1 store result score $blocked mt.tmp run function mart_area:api/blocked_dest
execute if score $blocked mt.tmp matches 1 run return run function mart_tp:rtp/reroll

scoreboard players set $rolled mt.tmp 1
