# mart:config/apply
# -----------------------------------------------------------------------------
# Copies mart:config settings into #key mt.cfg scores, clamping every value to
# a safe range, then writes the clamped values back so macros that read the
# storage directly always see sane numbers.
# Run this after editing the storage by hand (it also runs on /reload).
# -----------------------------------------------------------------------------

#> Module switches (any non-zero value counts as on)
execute store result score #on.tp mt.cfg run data get storage mart:config settings.modules.tp
execute store result score #on.bank mt.cfg run data get storage mart:config settings.modules.bank
execute store result score #on.shop mt.cfg run data get storage mart:config settings.modules.shop
execute store result score #on.area mt.cfg run data get storage mart:config settings.modules.area
execute store result score #on.claim mt.cfg run data get storage mart:config settings.modules.claim
execute unless score #on.tp mt.cfg matches 0 run scoreboard players set #on.tp mt.cfg 1
execute unless score #on.bank mt.cfg matches 0 run scoreboard players set #on.bank mt.cfg 1
execute unless score #on.shop mt.cfg matches 0 run scoreboard players set #on.shop mt.cfg 1
execute unless score #on.area mt.cfg matches 0 run scoreboard players set #on.area mt.cfg 1
execute unless score #on.claim mt.cfg matches 0 run scoreboard players set #on.claim mt.cfg 1

#> Teleports ------------------------------------------------------------------
# Request timeout: 10 s .. 10 min
execute store result score #tp.timeout_s mt.cfg run data get storage mart:config settings.tp.request_timeout
execute if score #tp.timeout_s mt.cfg matches ..9 run scoreboard players set #tp.timeout_s mt.cfg 10
execute if score #tp.timeout_s mt.cfg matches 601.. run scoreboard players set #tp.timeout_s mt.cfg 600
execute store result storage mart:config settings.tp.request_timeout int 1 run scoreboard players get #tp.timeout_s mt.cfg
scoreboard players operation #tp.timeout mt.cfg = #tp.timeout_s mt.cfg
scoreboard players operation #tp.timeout mt.cfg *= #20 mt.const

# TPA cooldown: 0 .. 1 h
execute store result score #tp.cd_s mt.cfg run data get storage mart:config settings.tp.tpa_cooldown
execute if score #tp.cd_s mt.cfg matches ..-1 run scoreboard players set #tp.cd_s mt.cfg 0
execute if score #tp.cd_s mt.cfg matches 3601.. run scoreboard players set #tp.cd_s mt.cfg 3600
execute store result storage mart:config settings.tp.tpa_cooldown int 1 run scoreboard players get #tp.cd_s mt.cfg
scoreboard players operation #tp.cd mt.cfg = #tp.cd_s mt.cfg
scoreboard players operation #tp.cd mt.cfg *= #20 mt.const

# RTP cooldown: 0 .. 24 h
execute store result score #rtp.cd_s mt.cfg run data get storage mart:config settings.tp.rtp_cooldown
execute if score #rtp.cd_s mt.cfg matches ..-1 run scoreboard players set #rtp.cd_s mt.cfg 0
execute if score #rtp.cd_s mt.cfg matches 86401.. run scoreboard players set #rtp.cd_s mt.cfg 86400
execute store result storage mart:config settings.tp.rtp_cooldown int 1 run scoreboard players get #rtp.cd_s mt.cfg
scoreboard players operation #rtp.cd mt.cfg = #rtp.cd_s mt.cfg
scoreboard players operation #rtp.cd mt.cfg *= #20 mt.const

# Warmup: 0 (instant) .. 30 s
execute store result score #tp.warmup_s mt.cfg run data get storage mart:config settings.tp.warmup
execute if score #tp.warmup_s mt.cfg matches ..-1 run scoreboard players set #tp.warmup_s mt.cfg 0
execute if score #tp.warmup_s mt.cfg matches 31.. run scoreboard players set #tp.warmup_s mt.cfg 30
execute store result storage mart:config settings.tp.warmup int 1 run scoreboard players get #tp.warmup_s mt.cfg
scoreboard players operation #tp.warmup mt.cfg = #tp.warmup_s mt.cfg
scoreboard players operation #tp.warmup mt.cfg *= #20 mt.const

# Home slots: 1 .. 20
execute store result score #tp.homes mt.cfg run data get storage mart:config settings.tp.home_slots
execute if score #tp.homes mt.cfg matches ..0 run scoreboard players set #tp.homes mt.cfg 1
execute if score #tp.homes mt.cfg matches 21.. run scoreboard players set #tp.homes mt.cfg 20
execute store result storage mart:config settings.tp.home_slots int 1 run scoreboard players get #tp.homes mt.cfg

# RTP max distance: 100 .. 1,000,000 blocks; min distance: 0 .. max-1
execute store result score #rtp.max mt.cfg run data get storage mart:config settings.tp.rtp_max
execute if score #rtp.max mt.cfg matches ..99 run scoreboard players set #rtp.max mt.cfg 100
execute if score #rtp.max mt.cfg matches 1000001.. run scoreboard players set #rtp.max mt.cfg 1000000
execute store result storage mart:config settings.tp.rtp_max int 1 run scoreboard players get #rtp.max mt.cfg
execute store result score #rtp.min mt.cfg run data get storage mart:config settings.tp.rtp_min
execute if score #rtp.min mt.cfg matches ..-1 run scoreboard players set #rtp.min mt.cfg 0
execute if score #rtp.min mt.cfg >= #rtp.max mt.cfg run scoreboard players operation #rtp.min mt.cfg = #rtp.max mt.cfg
execute if score #rtp.min mt.cfg = #rtp.max mt.cfg run scoreboard players remove #rtp.min mt.cfg 1
execute store result storage mart:config settings.tp.rtp_min int 1 run scoreboard players get #rtp.min mt.cfg

# RTP centre: inside the playable world (+/- 29,000,000)
execute store result score #rtp.cx mt.cfg run data get storage mart:config settings.tp.rtp_center_x
execute store result score #rtp.cz mt.cfg run data get storage mart:config settings.tp.rtp_center_z
execute if score #rtp.cx mt.cfg matches ..-29000001 run scoreboard players set #rtp.cx mt.cfg -29000000
execute if score #rtp.cx mt.cfg matches 29000001.. run scoreboard players set #rtp.cx mt.cfg 29000000
execute if score #rtp.cz mt.cfg matches ..-29000001 run scoreboard players set #rtp.cz mt.cfg -29000000
execute if score #rtp.cz mt.cfg matches 29000001.. run scoreboard players set #rtp.cz mt.cfg 29000000
execute store result storage mart:config settings.tp.rtp_center_x int 1 run scoreboard players get #rtp.cx mt.cfg
execute store result storage mart:config settings.tp.rtp_center_z int 1 run scoreboard players get #rtp.cz mt.cfg

# RTP attempts per use: 1 .. 10 (each failed landing may load a chunk)
execute store result score #rtp.tries mt.cfg run data get storage mart:config settings.tp.rtp_attempts
execute if score #rtp.tries mt.cfg matches ..0 run scoreboard players set #rtp.tries mt.cfg 1
execute if score #rtp.tries mt.cfg matches 11.. run scoreboard players set #rtp.tries mt.cfg 10
execute store result storage mart:config settings.tp.rtp_attempts int 1 run scoreboard players get #rtp.tries mt.cfg

# RTP allowed in the Nether / End
execute store result score #rtp.nether mt.cfg run data get storage mart:config settings.tp.rtp_nether
execute store result score #rtp.end mt.cfg run data get storage mart:config settings.tp.rtp_end
execute unless score #rtp.nether mt.cfg matches 0 run scoreboard players set #rtp.nether mt.cfg 1
execute unless score #rtp.end mt.cfg matches 0 run scoreboard players set #rtp.end mt.cfg 1

#> Server --------------------------------------------------------------------
# Command limit: big land and team actions (a large team disbanding, wiping a
# player with thousands of chunks) need more than the vanilla 65,536 commands
# in one tick. 1b raises maxCommandChainLength to 4,194,304 and remembers the
# old value; 0b puts the old value back. Uninstall always puts it back.
execute store result score #srv.chain mt.cfg run data get storage mart:config settings.server.raise_command_limit
execute unless score #srv.chain mt.cfg matches 0 run scoreboard players set #srv.chain mt.cfg 1
execute store result storage mart:config settings.server.raise_command_limit byte 1 run scoreboard players get #srv.chain mt.cfg
execute if score #srv.chain mt.cfg matches 1 run function mart:util/chain_raise
execute if score #srv.chain mt.cfg matches 0 run function mart:util/chain_restore
# World border centre (commands can read the border's size but not its centre).
# Set these if the border was moved with /worldborder center.
execute store result score #srv.bcx mt.cfg run data get storage mart:config settings.server.border_center_x
execute store result score #srv.bcz mt.cfg run data get storage mart:config settings.server.border_center_z

#> Bank ------------------------------------------------------------------------
# Value of one diamond: 1 .. 1000 (like netherite: a full inventory stays far
# below the balance cap and the score limit)
execute store result score #bank.dia mt.cfg run data get storage mart:config settings.bank.diamond_value
execute if score #bank.dia mt.cfg matches ..0 run scoreboard players set #bank.dia mt.cfg 1
execute if score #bank.dia mt.cfg matches 1001.. run scoreboard players set #bank.dia mt.cfg 1000
execute store result storage mart:config settings.bank.diamond_value int 1 run scoreboard players get #bank.dia mt.cfg

# Value of one diamond block: 1 .. 100
execute store result score #bank.block mt.cfg run data get storage mart:config settings.bank.block_value
execute if score #bank.block mt.cfg matches ..0 run scoreboard players set #bank.block mt.cfg 1
execute if score #bank.block mt.cfg matches 101.. run scoreboard players set #bank.block mt.cfg 100
execute store result storage mart:config settings.bank.block_value int 1 run scoreboard players get #bank.block mt.cfg

# Value of one netherite ingot: 1 .. 1000 (a full inventory of ingots,
# about 2,600, stays far below the balance cap and the score limit)
execute store result score #bank.neth mt.cfg run data get storage mart:config settings.bank.netherite_value
execute if score #bank.neth mt.cfg matches ..0 run scoreboard players set #bank.neth mt.cfg 1
execute if score #bank.neth mt.cfg matches 1001.. run scoreboard players set #bank.neth mt.cfg 1000
execute store result storage mart:config settings.bank.netherite_value int 1 run scoreboard players get #bank.neth mt.cfg

# Value of one netherite block: 1 .. 10000 (a full inventory of blocks,
# about 2,600, is at most about 26 million MB: below the score limit)
execute store result score #bank.nblock mt.cfg run data get storage mart:config settings.bank.netherite_block_value
execute if score #bank.nblock mt.cfg matches ..0 run scoreboard players set #bank.nblock mt.cfg 1
execute if score #bank.nblock mt.cfg matches 10001.. run scoreboard players set #bank.nblock mt.cfg 10000
execute store result storage mart:config settings.bank.netherite_block_value int 1 run scoreboard players get #bank.nblock mt.cfg

# Balance cap: 1 .. 2,000,000,000 (stays clear of the 2^31 score limit)
execute store result score #bank.max mt.cfg run data get storage mart:config settings.bank.max_balance
execute if score #bank.max mt.cfg matches ..0 run scoreboard players set #bank.max mt.cfg 1
execute if score #bank.max mt.cfg matches 2000000001.. run scoreboard players set #bank.max mt.cfg 2000000000
execute store result storage mart:config settings.bank.max_balance int 1 run scoreboard players get #bank.max mt.cfg

# History entries kept per player: 1 .. 50
execute store result score #bank.hist mt.cfg run data get storage mart:config settings.bank.history_size
execute if score #bank.hist mt.cfg matches ..0 run scoreboard players set #bank.hist mt.cfg 1
execute if score #bank.hist mt.cfg matches 51.. run scoreboard players set #bank.hist mt.cfg 50
execute store result storage mart:config settings.bank.history_size int 1 run scoreboard players get #bank.hist mt.cfg

# Baltop cache lifetime: 10 s .. 1 h
execute store result score #bank.top_s mt.cfg run data get storage mart:config settings.bank.baltop_cache
execute if score #bank.top_s mt.cfg matches ..9 run scoreboard players set #bank.top_s mt.cfg 10
execute if score #bank.top_s mt.cfg matches 3601.. run scoreboard players set #bank.top_s mt.cfg 3600
execute store result storage mart:config settings.bank.baltop_cache int 1 run scoreboard players get #bank.top_s mt.cfg
scoreboard players operation #bank.top mt.cfg = #bank.top_s mt.cfg
scoreboard players operation #bank.top mt.cfg *= #20 mt.const

#> Shops -----------------------------------------------------------------------
# Shops per player: 0 .. 50
execute store result score #shop.max mt.cfg run data get storage mart:config settings.shop.per_player
execute if score #shop.max mt.cfg matches ..-1 run scoreboard players set #shop.max mt.cfg 0
execute if score #shop.max mt.cfg matches 51.. run scoreboard players set #shop.max mt.cfg 50
execute store result storage mart:config settings.shop.per_player int 1 run scoreboard players get #shop.max mt.cfg

# Item types per shop: 1 .. 64
execute store result score #shop.listings mt.cfg run data get storage mart:config settings.shop.listings
execute if score #shop.listings mt.cfg matches ..0 run scoreboard players set #shop.listings mt.cfg 1
execute if score #shop.listings mt.cfg matches 65.. run scoreboard players set #shop.listings mt.cfg 64
execute store result storage mart:config settings.shop.listings int 1 run scoreboard players get #shop.listings mt.cfg

# Stock per listing: 1 .. 100,000 items
execute store result score #shop.stock mt.cfg run data get storage mart:config settings.shop.max_stock
execute if score #shop.stock mt.cfg matches ..0 run scoreboard players set #shop.stock mt.cfg 1
execute if score #shop.stock mt.cfg matches 100001.. run scoreboard players set #shop.stock mt.cfg 100000
execute store result storage mart:config settings.shop.max_stock int 1 run scoreboard players get #shop.stock mt.cfg

# Unit price: 1 .. 1,000,000 MB. With max_buy <= 256 a total never passes 2^31.
execute store result score #shop.price mt.cfg run data get storage mart:config settings.shop.max_price
execute if score #shop.price mt.cfg matches ..0 run scoreboard players set #shop.price mt.cfg 1
execute if score #shop.price mt.cfg matches 1000001.. run scoreboard players set #shop.price mt.cfg 1000000
execute store result storage mart:config settings.shop.max_price int 1 run scoreboard players get #shop.price mt.cfg

# Items per purchase: 1 .. 256 (also caps item entities spawned per purchase)
execute store result score #shop.buy mt.cfg run data get storage mart:config settings.shop.max_buy
execute if score #shop.buy mt.cfg matches ..0 run scoreboard players set #shop.buy mt.cfg 1
execute if score #shop.buy mt.cfg matches 257.. run scoreboard players set #shop.buy mt.cfg 256
execute store result storage mart:config settings.shop.max_buy int 1 run scoreboard players get #shop.buy mt.cfg

# Listings per menu page: 1 .. 16
execute store result score #shop.page mt.cfg run data get storage mart:config settings.shop.page_size
execute if score #shop.page mt.cfg matches ..0 run scoreboard players set #shop.page mt.cfg 1
execute if score #shop.page mt.cfg matches 17.. run scoreboard players set #shop.page mt.cfg 16
execute store result storage mart:config settings.shop.page_size int 1 run scoreboard players get #shop.page mt.cfg

# Active coupons per owner: 1 .. 500
execute store result score #shop.coupons mt.cfg run data get storage mart:config settings.shop.coupons_per_owner
execute if score #shop.coupons mt.cfg matches ..0 run scoreboard players set #shop.coupons mt.cfg 1
execute if score #shop.coupons mt.cfg matches 501.. run scoreboard players set #shop.coupons mt.cfg 500
execute store result storage mart:config settings.shop.coupons_per_owner int 1 run scoreboard players get #shop.coupons mt.cfg

# Admin buy-back limit window: 1 min .. 30 days
execute store result score #shop.window_s mt.cfg run data get storage mart:config settings.shop.buyback_window
execute if score #shop.window_s mt.cfg matches ..59 run scoreboard players set #shop.window_s mt.cfg 60
execute if score #shop.window_s mt.cfg matches 2592001.. run scoreboard players set #shop.window_s mt.cfg 2592000
execute store result storage mart:config settings.shop.buyback_window int 1 run scoreboard players get #shop.window_s mt.cfg
scoreboard players operation #shop.window mt.cfg = #shop.window_s mt.cfg
scoreboard players operation #shop.window mt.cfg *= #20 mt.const

# How close a buyer must stand to the stall: 3 .. 64 blocks
execute store result score #shop.range mt.cfg run data get storage mart:config settings.shop.use_range
execute if score #shop.range mt.cfg matches ..2 run scoreboard players set #shop.range mt.cfg 3
execute if score #shop.range mt.cfg matches 65.. run scoreboard players set #shop.range mt.cfg 64
execute store result storage mart:config settings.shop.use_range int 1 run scoreboard players get #shop.range mt.cfg

#> Areas -----------------------------------------------------------------------
# Largest side length: 4 .. 256 blocks
execute store result score #area.size mt.cfg run data get storage mart:config settings.area.max_size
execute if score #area.size mt.cfg matches ..3 run scoreboard players set #area.size mt.cfg 4
execute if score #area.size mt.cfg matches 257.. run scoreboard players set #area.size mt.cfg 256
execute store result storage mart:config settings.area.max_size int 1 run scoreboard players get #area.size mt.cfg

# Areas per player (active + pending): 0 .. 20
execute store result score #area.max mt.cfg run data get storage mart:config settings.area.per_player
execute if score #area.max mt.cfg matches ..-1 run scoreboard players set #area.max mt.cfg 0
execute if score #area.max mt.cfg matches 21.. run scoreboard players set #area.max mt.cfg 20
execute store result storage mart:config settings.area.per_player int 1 run scoreboard players get #area.max mt.cfg

# No-interact strip outside the border: 0 .. 16 blocks
execute store result score #area.lock mt.cfg run data get storage mart:config settings.area.lock_margin
execute if score #area.lock mt.cfg matches ..-1 run scoreboard players set #area.lock mt.cfg 0
execute if score #area.lock mt.cfg matches 17.. run scoreboard players set #area.lock mt.cfg 16
execute store result storage mart:config settings.area.lock_margin int 1 run scoreboard players get #area.lock mt.cfg

# Proximity margin: 8 .. 64, and always at least lock_margin + 4
execute store result score #area.near mt.cfg run data get storage mart:config settings.area.near_margin
execute if score #area.near mt.cfg matches ..7 run scoreboard players set #area.near mt.cfg 8
execute if score #area.near mt.cfg matches 65.. run scoreboard players set #area.near mt.cfg 64
scoreboard players operation $min mt.tmp = #area.lock mt.cfg
scoreboard players add $min mt.tmp 4
execute if score #area.near mt.cfg < $min mt.tmp run scoreboard players operation #area.near mt.cfg = $min mt.tmp
execute store result storage mart:config settings.area.near_margin int 1 run scoreboard players get #area.near mt.cfg

#> Land claims ----------------------------------------------------------------
# Free chunks per player: 0 .. 1000
execute store result score #cl.free mt.cfg run data get storage mart:config settings.claim.free_chunks
execute if score #cl.free mt.cfg matches ..-1 run scoreboard players set #cl.free mt.cfg 0
execute if score #cl.free mt.cfg matches 1001.. run scoreboard players set #cl.free mt.cfg 1000
execute store result storage mart:config settings.claim.free_chunks int 1 run scoreboard players get #cl.free mt.cfg

# Most chunks one player may hold (free + bought): 1 .. 10,000
execute store result score #cl.max mt.cfg run data get storage mart:config settings.claim.max_chunks
execute if score #cl.max mt.cfg matches ..0 run scoreboard players set #cl.max mt.cfg 1
# At most 2,000: with 50-member teams that keeps the biggest land action
# (a disband, about 20 commands per chunk) inside the raised command limit.
execute if score #cl.max mt.cfg matches 2001.. run scoreboard players set #cl.max mt.cfg 2000
execute store result storage mart:config settings.claim.max_chunks int 1 run scoreboard players get #cl.max mt.cfg

# Price of one extra chunk: 0 (buying off) .. 1,000,000 MB. Purchases are capped
# at 100 chunks, so a total never passes 2^31.
execute store result score #cl.price mt.cfg run data get storage mart:config settings.claim.chunk_price
execute if score #cl.price mt.cfg matches ..-1 run scoreboard players set #cl.price mt.cfg 0
execute if score #cl.price mt.cfg matches 1000001.. run scoreboard players set #cl.price mt.cfg 1000000
execute store result storage mart:config settings.claim.chunk_price int 1 run scoreboard players get #cl.price mt.cfg

# Strip next to claims where strangers in the wilderness can't build: 0 .. 8
execute store result score #cl.border mt.cfg run data get storage mart:config settings.claim.border
execute if score #cl.border mt.cfg matches ..-1 run scoreboard players set #cl.border mt.cfg 0
execute if score #cl.border mt.cfg matches 9.. run scoreboard players set #cl.border mt.cfg 8
execute store result storage mart:config settings.claim.border int 1 run scoreboard players get #cl.border mt.cfg

# Claiming next to another owner's land needs their trust
execute store result score #cl.consent mt.cfg run data get storage mart:config settings.claim.neighbor_consent
execute unless score #cl.consent mt.cfg matches 0 run scoreboard players set #cl.consent mt.cfg 1

# Dimensions where land can be claimed
execute store result score #cl.ow mt.cfg run data get storage mart:config settings.claim.overworld
execute store result score #cl.nether mt.cfg run data get storage mart:config settings.claim.nether
execute store result score #cl.end mt.cfg run data get storage mart:config settings.claim.end
execute unless score #cl.ow mt.cfg matches 0 run scoreboard players set #cl.ow mt.cfg 1
execute unless score #cl.nether mt.cfg matches 0 run scoreboard players set #cl.nether mt.cfg 1
execute unless score #cl.end mt.cfg matches 0 run scoreboard players set #cl.end mt.cfg 1

# Trusted players per owner: 1 .. 200
execute store result score #cl.trust mt.cfg run data get storage mart:config settings.claim.trust_limit
execute if score #cl.trust mt.cfg matches ..0 run scoreboard players set #cl.trust mt.cfg 1
execute if score #cl.trust mt.cfg matches 201.. run scoreboard players set #cl.trust mt.cfg 200
execute store result storage mart:config settings.claim.trust_limit int 1 run scoreboard players get #cl.trust mt.cfg

# Members per team: 2 .. 50
execute store result score #cl.tsize mt.cfg run data get storage mart:config settings.claim.team_size
execute if score #cl.tsize mt.cfg matches ..1 run scoreboard players set #cl.tsize mt.cfg 2
execute if score #cl.tsize mt.cfg matches 51.. run scoreboard players set #cl.tsize mt.cfg 50
execute store result storage mart:config settings.claim.team_size int 1 run scoreboard players get #cl.tsize mt.cfg

# Hours (server running time) a team may stay over its land pool: 1 .. 720
execute store result score #cl.graceh mt.cfg run data get storage mart:config settings.claim.team_grace_hours
execute if score #cl.graceh mt.cfg matches ..0 run scoreboard players set #cl.graceh mt.cfg 1
execute if score #cl.graceh mt.cfg matches 721.. run scoreboard players set #cl.graceh mt.cfg 720
execute store result storage mart:config settings.claim.team_grace_hours int 1 run scoreboard players get #cl.graceh mt.cfg
scoreboard players operation #cl.grace mt.cfg = #cl.graceh mt.cfg
scoreboard players operation #cl.grace mt.cfg *= #72000 mt.const
# Limits may have changed: every team is checked in its own command run.
schedule function mart_claim:team/over_scan 1t replace

#> Area boxes are precomputed per config, so rebuild them now.
# Margins may have changed: rebuild the area index in its own command run
# (review fix: inside mart:load a few hundred areas could hit the command limit).
schedule function mart_area:index/rebuild 1t replace
