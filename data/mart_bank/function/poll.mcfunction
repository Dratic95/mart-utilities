# mart_bank:poll
# Dispatches bank triggers used this tick.

execute as @a[scores={deposit=1..}] at @s run function mart_bank:cmd/deposit
execute as @a[scores={balance=1..}] at @s run function mart_bank:cmd/balance
execute as @a[scores={pay=1..}] at @s run function mart_bank:cmd/pay
execute as @a[scores={baltop=1..}] at @s run function mart_bank:cmd/baltop
execute as @a[scores={mbhistory=1..}] at @s run function mart_bank:cmd/mbhistory
