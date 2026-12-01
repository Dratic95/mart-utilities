# mart_bank:api/self_balance
# $bal = balance of @s.

data modify storage mart:tmp bk set value {}
execute store result storage mart:tmp bk.id int 1 run scoreboard players get @s mt.id
function mart_bank:api/get with storage mart:tmp bk
