# mart:uninstall_confirm
# -----------------------------------------------------------------------------
# OP: removes everything this pack created, then disables it so a /reload
# doesn't set it all up again. Entities in unloaded chunks can't be reached;
# without the pack they are inert (clicking them does nothing).
# -----------------------------------------------------------------------------

#> Stop the loops and give everyone their reach back
schedule clear mart:loop/second
execute as @a run attribute @s minecraft:player.block_interaction_range modifier remove mart:area_lock
execute as @a run attribute @s minecraft:player.entity_interaction_range modifier remove mart:area_lock
execute as @a run attribute @s minecraft:player.block_interaction_range modifier remove mart:pearl_lock
execute as @a run attribute @s minecraft:player.entity_interaction_range modifier remove mart:pearl_lock
execute as @a run attribute @s minecraft:player.block_break_speed modifier remove mart:pearl_lock
tag @a remove mt.pl_lock
tag @a remove mt.pl_fly
tag @a remove mt.locked
tag @a remove mt.near
tag @a remove mt.lock_now
tag @a remove mt.pwarn
execute as @a run attribute @s minecraft:player.block_interaction_range modifier remove mart:claim_block
execute as @a run attribute @s minecraft:player.entity_interaction_range modifier remove mart:claim_entity
execute as @a run attribute @s minecraft:player.block_break_speed modifier remove mart:claim_break
tag @a remove mt.cl_mod
tag @a remove mt.cl_hot
tag @a remove mt.cl_fence
tag @a remove mt.cl_mixed
tag @a remove mt.cl_nearno
tag @a remove mt.cl_edge
tag @a remove mt.cl_nobd
tag @a remove mt.cl_inpass
tag @a remove mt.cl_died
tag @e[type=creeper,tag=mt.cl_defused] remove mt.cl_defused

#> Loaded entities (stalls, kiosks, warmup anchors)
kill @e[type=#mart:stall_parts,tag=mt.stall]
kill @e[type=#mart:stall_parts,tag=mt.kiosk_part]
kill @e[type=marker,tag=mt.anchor]

#> Saved data
# Put the command limit back to what it was before the pack raised it.
function mart:util/chain_restore
data remove storage mart:config settings
data remove storage mart:players next_id
data remove storage mart:players list
data remove storage mart:const prefix
data remove storage mart:const chars
data remove storage mart_tp:data homes
data remove storage mart_tp:data warps
data remove storage mart_tp:data next_warp
data remove storage mart_tp:data back
data remove storage mart_tp:data spawn
data remove storage mart_bank:data history
data remove storage mart_bank:data top
data remove storage mart_bank:data top_until
data remove storage mart_shop:data next_id
data remove storage mart_shop:data shops
data remove storage mart_deals:data coupons
data remove storage mart_deals:data next_serial
data remove storage mart_area:data next_id
data remove storage mart_area:data areas
data remove storage mart_area:data index
data remove storage mart_area:data ib
data remove storage mart_area:data hot
data remove storage mart_area:data drafts
data remove storage mart_claim:data chunks
data remove storage mart_claim:data owners
data remove storage mart_claim:data tb
data remove storage mart_claim:data regions
data remove storage mart_claim:data rv
data remove storage mart_claim:data rebuild
data remove storage mart_claim:data teams
data remove storage mart_claim:data pt
data remove storage mart_claim:data invites
data remove storage mart_claim:data over
data remove storage mart_claim:data tnext
data remove storage mart_claim:data tids
data remove storage mart_claim:data tidsm
schedule clear mart_claim:util/tids_migrate
schedule clear mart_claim:util/regions_tick
schedule clear mart_claim:team/over_scan
schedule clear mart_area:index/rebuild
schedule clear mart_bank:top/rebuild_tick
data remove storage mart_bank:data topb
tag @a remove mt.bt_wait
data remove storage mart_claim:data view

#> Scoreboards (generated from every module's load function)
scoreboard objectives remove mt.id
scoreboard objectives remove mt.leave
scoreboard objectives remove mt.tmp
scoreboard objectives remove mt.const
scoreboard objectives remove mt.cfg
scoreboard objectives remove mt.bal
scoreboard objectives remove mt.await
scoreboard objectives remove mt.ctx_shop
scoreboard objectives remove mt.ctx_item
scoreboard objectives remove mt.ctx_area
scoreboard objectives remove mt.ctx_player
scoreboard objectives remove mt.ctx_qty
scoreboard objectives remove mt.pl_win
scoreboard objectives remove mt.ctx_price
scoreboard objectives remove mt.ctx_bb
scoreboard objectives remove mt.ctx_per
scoreboard objectives remove mt.ctx_pp1
scoreboard objectives remove mt.ctx_pp2
scoreboard objectives remove mt.ctx_pp3
scoreboard objectives remove mt.ctx_period
scoreboard objectives remove mt.click
scoreboard objectives remove amount
scoreboard objectives remove mart
scoreboard objectives remove areas
scoreboard objectives remove areapos
scoreboard objectives remove areareview
scoreboard objectives remove mt.aid
scoreboard objectives remove mt.ok_area
scoreboard objectives remove mt.a_force
scoreboard objectives remove mt.a_pc
scoreboard objectives remove mt.a_pp
scoreboard objectives remove mt.no_area
scoreboard objectives remove mt.sx
scoreboard objectives remove mt.sy
scoreboard objectives remove mt.sz
scoreboard objectives remove mt.sdim
scoreboard objectives remove mt.amsg
scoreboard objectives remove mt.preview
scoreboard objectives remove mt.prev_id
scoreboard objectives remove mt.pu
scoreboard objectives remove mt.pu_area
scoreboard objectives remove deposit
scoreboard objectives remove balance
scoreboard objectives remove pay
scoreboard objectives remove baltop
scoreboard objectives remove mbhistory
scoreboard objectives remove mt.w_kind
scoreboard objectives remove mt.w_id
scoreboard objectives remove mt.w_p
scoreboard objectives remove mt.w_scope
scoreboard objectives remove mt.w_v
scoreboard objectives remove shop
scoreboard objectives remove shopsell
scoreboard objectives remove mt.sid
scoreboard objectives remove mt.owner
scoreboard objectives remove mt.page
scoreboard objectives remove tpa
scoreboard objectives remove tpahere
scoreboard objectives remove tpaccept
scoreboard objectives remove tpdeny
scoreboard objectives remove tpcancel
scoreboard objectives remove home
scoreboard objectives remove homes
scoreboard objectives remove sethome
scoreboard objectives remove delhome
scoreboard objectives remove warp
scoreboard objectives remove warps
scoreboard objectives remove rtp
scoreboard objectives remove spawn
scoreboard objectives remove back
scoreboard objectives remove mt.deaths
scoreboard objectives remove mt.tp_from
scoreboard objectives remove mt.tp_type
scoreboard objectives remove mt.tp_until
scoreboard objectives remove mt.tp_sent
scoreboard objectives remove mt.tp_cd
scoreboard objectives remove mt.rtp_cd
scoreboard objectives remove mt.warm
scoreboard objectives remove mt.warm_act
scoreboard objectives remove mt.warm_arg
scoreboard objectives remove mt.hurt
scoreboard objectives remove claim
scoreboard objectives remove unclaim
scoreboard objectives remove claims
scoreboard objectives remove trust
scoreboard objectives remove mt.cl_pearl
scoreboard objectives remove mt.cl_chorus
scoreboard objectives remove mt.cl_dead
scoreboard objectives remove mt.cl_cx
scoreboard objectives remove mt.cl_cz
scoreboard objectives remove mt.cl_dim
scoreboard objectives remove mt.cl_rev
scoreboard objectives remove mt.cl_o
scoreboard objectives remove mt.cl_p
scoreboard objectives remove mt.cl_n
scoreboard objectives remove mt.cl_s
scoreboard objectives remove mt.cl_e
scoreboard objectives remove mt.cl_w
scoreboard objectives remove mt.cl_ne
scoreboard objectives remove mt.cl_nw
scoreboard objectives remove mt.cl_se
scoreboard objectives remove mt.cl_sw
scoreboard objectives remove mt.cl_bx
scoreboard objectives remove mt.cl_bz
scoreboard objectives remove mt.cl_fb
scoreboard objectives remove mt.cl_fe
scoreboard objectives remove mt.cl_ab
scoreboard objectives remove mt.cl_ae
scoreboard objectives remove mt.cl_ak
scoreboard objectives remove mt.cl_force
scoreboard objectives remove mt.cl_po
scoreboard objectives remove mt.cl_pp
scoreboard objectives remove mt.cl_pd
scoreboard objectives remove mt.cl_mx
scoreboard objectives remove mt.cl_mz
scoreboard objectives remove mt.cl_md
scoreboard objectives remove mt.cl_sx
scoreboard objectives remove mt.cl_sz
scoreboard objectives remove mt.cl_sd
scoreboard objectives remove mt.cl_as
scoreboard objectives remove mt.cl_view
scoreboard objectives remove mt.cl_msg
scoreboard objectives remove team
scoreboard objectives remove mt.team
scoreboard objectives remove mt.cl_no
scoreboard objectives remove mt.cl_nd
scoreboard objectives remove mt.cl_eg
scoreboard objectives remove mt.cl_ox
scoreboard objectives remove mt.cl_oy
scoreboard objectives remove mt.cl_oz
scoreboard objectives remove mt.cl_od
scoreboard objectives remove mt.cl_ot
scoreboard objectives remove mt.cl_kmsg
scoreboard objectives remove mt.cl_kfail

#> Done. Disable the pack (the common folder names are tried; others need
#> /datapack disable "<its id>" by hand, see /datapack list).
tellraw @s ["",{"text":"[Mart] ","color":"gold"},{"text":"Mart Utilities","color":"gray","hoverEvent":{"action":"show_text","contents":"A datapack made by Dratic95 for MartinAngelTV's minecraft server, fuck martin btw"}},{"text":" was uninstalled. Disable or delete the datapack now, otherwise the next /reload sets it up fresh.","color":"gray"}]
# Review fix (claims loop 1): modifiers are saved with each player, so anyone
# offline right now keeps theirs. Ops get the commands to clear them.
tellraw @s ["",{"text":"[Mart] ","color":"gold"},{"text":"Players who are offline now may still carry reach limits from areas or land claims. When one joins, run: ","color":"gray"},{"text":"[these commands]","color":"yellow","hoverEvent":{"action":"show_text","contents":"/attribute <player> minecraft:player.block_interaction_range modifier remove mart:claim_block (and mart:area_lock, mart:pearl_lock)\n/attribute <player> minecraft:player.entity_interaction_range modifier remove mart:claim_entity (and mart:area_lock, mart:pearl_lock)\n/attribute <player> minecraft:player.block_break_speed modifier remove mart:claim_break (and mart:pearl_lock)"},"clickEvent":{"action":"suggest_command","value":"/attribute <player> minecraft:player.block_interaction_range modifier remove mart:claim_block"}}]
datapack disable "file/mart_utilities"
datapack disable "file/mart_utilities.zip"
