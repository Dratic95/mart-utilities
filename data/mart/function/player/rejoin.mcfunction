# mart:player/rejoin
# A known player logged back in (their leave_game stat went up).
# Context: as/at the player.

scoreboard players reset @s mt.leave
function mart:player/reset_state
function mart:trigger/enable_self
function mart:player/notices
