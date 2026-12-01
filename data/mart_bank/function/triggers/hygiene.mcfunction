# mart_bank:triggers/hygiene - resets negative bank trigger values.

scoreboard players set @a[scores={deposit=..-1}] deposit 0
scoreboard players set @a[scores={balance=..-1}] balance 0
scoreboard players set @a[scores={pay=..-1}] pay 0
scoreboard players set @a[scores={baltop=..-1}] baltop 0
scoreboard players set @a[scores={mbhistory=..-1}] mbhistory 0
