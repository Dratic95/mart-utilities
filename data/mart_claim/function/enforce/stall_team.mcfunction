# A stall or kiosk (@s) near a visitor on team land: does its owner belong to
# that team ($co)? Then the visitor keeps entity reach ($re 3).
data modify storage mart:tmp st set value {}
execute store result storage mart:tmp st.p int 1 run scoreboard players get @s mt.owner
execute store result score $stt mt.tmp run function mart_claim:team/area_team with storage mart:tmp st
execute if score $stt mt.tmp = $co mt.tmp run scoreboard players set $re mt.tmp 3
