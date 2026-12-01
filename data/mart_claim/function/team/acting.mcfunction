# mart_claim:team/acting
# util/acting for a member managing their team's land (team/is_mine ran just
# before). Output: $own (the team), $role (their role).
scoreboard players operation $own mt.tmp = $tmy mt.tmp
scoreboard players operation $role mt.tmp = $trole mt.tmp
return 1
