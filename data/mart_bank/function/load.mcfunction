# mart_bank:load
# Creates the bank's triggers and storage (idempotent). Balances themselves
# live in mt.bal on #<player id> holders (created by mart:load).

scoreboard objectives add deposit trigger
scoreboard objectives add balance trigger
scoreboard objectives add pay trigger
scoreboard objectives add baltop trigger
scoreboard objectives add mbhistory trigger

execute unless data storage mart_bank:data history run data modify storage mart_bank:data history set value []
execute unless data storage mart_bank:data top run data modify storage mart_bank:data top set value []
execute unless data storage mart_bank:data top_until run data modify storage mart_bank:data top_until set value 0
# A top-10 recount that was under way carries on.
execute if data storage mart_bank:data topb run schedule function mart_bank:top/rebuild_tick 1t replace
