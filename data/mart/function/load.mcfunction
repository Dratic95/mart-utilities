# mart:load
# -----------------------------------------------------------------------------
# Entry point for world load and every /reload.
# Every step here is idempotent: it creates what is missing and never wipes
# saved data, so reloading the pack at any time is safe.
# -----------------------------------------------------------------------------

#> Core scoreboards
scoreboard objectives add mt.id dummy
scoreboard objectives add mt.leave minecraft.custom:minecraft.leave_game
scoreboard objectives add mt.tmp dummy
scoreboard objectives add mt.const dummy
scoreboard objectives add mt.cfg dummy
# Balances live on fake holders #<player id>; the account opens on first join.
scoreboard objectives add mt.bal dummy
scoreboard objectives add mt.await dummy
scoreboard objectives add mt.ctx_shop dummy
scoreboard objectives add mt.ctx_item dummy
scoreboard objectives add mt.ctx_area dummy
scoreboard objectives add mt.ctx_player dummy
scoreboard objectives add mt.ctx_qty dummy
# Ticks a thrown pearl counts as fresh (mart:player/pearl_guard).
scoreboard objectives add mt.pl_win dummy
# Prices the player was shown (shop unit, admin buy-back, pass per period) and
# the pass period an area price prompt is for (stress fix).
scoreboard objectives add mt.ctx_price dummy
scoreboard objectives add mt.ctx_bb dummy
scoreboard objectives add mt.ctx_per dummy
scoreboard objectives add mt.ctx_pp1 dummy
scoreboard objectives add mt.ctx_pp2 dummy
scoreboard objectives add mt.ctx_pp3 dummy
scoreboard objectives add mt.ctx_period dummy

#> Core triggers (menu clicks, number entry, help)
scoreboard objectives add mt.click trigger
scoreboard objectives add amount trigger
scoreboard objectives add mart trigger

#> Numeric constants for score maths
scoreboard players set #-1 mt.const -1
scoreboard players set #2 mt.const 2
scoreboard players set #10 mt.const 10
scoreboard players set #20 mt.const 20
scoreboard players set #60 mt.const 60
scoreboard players set #100 mt.const 100
scoreboard players set #512 mt.const 512
scoreboard players set #1200 mt.const 1200
scoreboard players set #72000 mt.const 72000
# One day in ticks (review fix: "time left" texts divided by an unset constant)
scoreboard players set #1728000 mt.const 1728000
scoreboard players set #100000 mt.const 100000

#> Chat prefixes, rendered with {"nbt":"prefix.<module>","storage":"mart:const","interpret":true}
data modify storage mart:const prefix set value {mart:'{"text":"[Mart] ","color":"gold"}',tp:'{"text":"[TP] ","color":"aqua"}',bank:'{"text":"[Bank] ","color":"green"}',shop:'{"text":"[Shop] ","color":"gold"}',deals:'{"text":"[Deals] ","color":"yellow"}',area:'{"text":"[Area] ","color":"light_purple"}',land:'{"text":"[Land] ","color":"dark_green"}',team:'{"text":"[Team] ","color":"dark_aqua"}',staff:'{"text":"[Staff] ","color":"red"}'}

#> Characters allowed in a "safe" player name (see mart:player/safe_name)
data modify storage mart:const chars set value {a:1b,b:1b,c:1b,d:1b,e:1b,f:1b,g:1b,h:1b,i:1b,j:1b,k:1b,l:1b,m:1b,n:1b,o:1b,p:1b,q:1b,r:1b,s:1b,t:1b,u:1b,v:1b,w:1b,x:1b,y:1b,z:1b,A:1b,B:1b,C:1b,D:1b,E:1b,F:1b,G:1b,H:1b,I:1b,J:1b,K:1b,L:1b,M:1b,N:1b,O:1b,P:1b,Q:1b,R:1b,S:1b,T:1b,U:1b,V:1b,W:1b,X:1b,Y:1b,Z:1b,"0":1b,"1":1b,"2":1b,"3":1b,"4":1b,"5":1b,"6":1b,"7":1b,"8":1b,"9":1b,"_":1b}

#> Player registry. Ids start at 101 so they never clash with small menu numbers.
execute unless data storage mart:players next_id run data modify storage mart:players next_id set value 101
execute unless data storage mart:players list run data modify storage mart:players list set value []

#> Settings: fill in defaults for missing keys, then mirror into mt.cfg scores
function mart:config/load

#> Modules
function mart_tp:load
function mart_bank:load
function mart_shop:load
function mart_deals:load
function mart_area:load
function mart_claim:load

#> Start the once-a-second loop and make sure everyone online can use triggers
# append, not replace: reloading faster than once a second used to push the
# loop back every time, so it never ran. An extra run collapses at once,
# because loop/second reschedules itself with replace (stress fix).
schedule function mart:loop/second 20t append
function mart:trigger/enable_all
