# mart:event/clicked_by_me
# Context: as an interaction entity. Returns 1 if the last player to click it
# is the one tagged mt.clicker.

execute on target if entity @s[tag=mt.clicker] run return 1
return 0
