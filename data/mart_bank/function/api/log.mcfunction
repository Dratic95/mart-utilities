# mart_bank:api/log
# Adds an entry to a player's history (kept to the configured size).
# Input: $pid, $kind, $amt, $other. Kinds: 1 deposit, 2 paid, 3 received,
# 4 shop purchase, 5 shop sale, 6 pass bought, 7 pass sold, 8 admin added,
# 9 sold to server, 10 admin removed, 11 land chunks bought (other = chunks),
# 12 netherite deposit.

data modify storage mart:tmp lg set value {}
execute store result storage mart:tmp lg.p int 1 run scoreboard players get $pid mt.tmp
execute store result storage mart:tmp lg.k int 1 run scoreboard players get $kind mt.tmp
execute store result storage mart:tmp lg.a int 1 run scoreboard players get $amt mt.tmp
execute store result storage mart:tmp lg.o int 1 run scoreboard players get $other mt.tmp
function mart_bank:history/append with storage mart:tmp lg
