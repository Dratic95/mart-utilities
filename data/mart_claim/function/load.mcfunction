# mart_claim:load
# -----------------------------------------------------------------------------
# Land claims (architecture.md, section 12). Idempotent: creates whatever is
# missing and never wipes saved land.
# -----------------------------------------------------------------------------

#> Player triggers
scoreboard objectives add claim trigger
scoreboard objectives add unclaim trigger
scoreboard objectives add claims trigger
scoreboard objectives add trust trigger

#> Ways of moving without walking: those players are checked every tick for a moment
scoreboard objectives add mt.cl_pearl minecraft.used:minecraft.ender_pearl
scoreboard objectives add mt.cl_chorus minecraft.used:minecraft.chorus_fruit
scoreboard objectives add mt.cl_dead deathCount

#> Cached chunk, rule revision, owner and rights where the player stands
scoreboard objectives add mt.cl_cx dummy
scoreboard objectives add mt.cl_cz dummy
scoreboard objectives add mt.cl_dim dummy
scoreboard objectives add mt.cl_rev dummy
scoreboard objectives add mt.cl_o dummy
scoreboard objectives add mt.cl_p dummy
#> The 8 chunks around: 1 = fewer block rights there, 2 = fewer entity rights, 3 = both
scoreboard objectives add mt.cl_n dummy
scoreboard objectives add mt.cl_s dummy
scoreboard objectives add mt.cl_e dummy
scoreboard objectives add mt.cl_w dummy
scoreboard objectives add mt.cl_ne dummy
scoreboard objectives add mt.cl_nw dummy
scoreboard objectives add mt.cl_se dummy
scoreboard objectives add mt.cl_sw dummy
#> Reach fence cache: the block it was worked out for and its two results
scoreboard objectives add mt.cl_bx dummy
scoreboard objectives add mt.cl_bz dummy
scoreboard objectives add mt.cl_fb dummy
scoreboard objectives add mt.cl_fe dummy
#> Limits currently applied: block reach (5 = normal), entity reach (3), mining (1)
scoreboard objectives add mt.cl_ab dummy
scoreboard objectives add mt.cl_ae dummy
scoreboard objectives add mt.cl_ak dummy
#> Ticks left of forced per-tick checks (teleports, pearls, respawns)
scoreboard objectives add mt.cl_force dummy
#> Area pass rights for this tick, written by mart_area:enforce/pass_rights
scoreboard objectives add mt.cl_po dummy
scoreboard objectives add mt.cl_pp dummy
scoreboard objectives add mt.cl_pd dummy
#> Menus: map centre, selected chunk, owner being edited, border view, message limiter
scoreboard objectives add mt.cl_mx dummy
scoreboard objectives add mt.cl_mz dummy
scoreboard objectives add mt.cl_md dummy
scoreboard objectives add mt.cl_sx dummy
scoreboard objectives add mt.cl_sz dummy
scoreboard objectives add mt.cl_sd dummy
scoreboard objectives add mt.cl_as dummy
scoreboard objectives add mt.cl_view dummy
scoreboard objectives add mt.cl_msg dummy
#> Teams: trigger, cached team of online players
scoreboard objectives add team trigger
scoreboard objectives add mt.team dummy
#> Kept out: in a denied chunk, closed neighbour sides, border colours, last
#> spot outside (block, dimension, gametime), message limiter
scoreboard objectives add mt.cl_no dummy
scoreboard objectives add mt.cl_nd dummy
scoreboard objectives add mt.cl_eg dummy
scoreboard objectives add mt.cl_ox dummy
scoreboard objectives add mt.cl_oy dummy
scoreboard objectives add mt.cl_oz dummy
scoreboard objectives add mt.cl_od dummy
scoreboard objectives add mt.cl_ot dummy
scoreboard objectives add mt.cl_kmsg dummy
scoreboard objectives add mt.cl_kfail dummy

#> Constants
scoreboard players set #7 mt.const 7
scoreboard players set #4 mt.const 4
scoreboard players set #8 mt.const 8
scoreboard players set #16 mt.const 16

#> Saved land
execute unless data storage mart_claim:data chunks run data modify storage mart_claim:data chunks set value {}
execute unless data storage mart_claim:data owners run data modify storage mart_claim:data owners set value {}
execute unless data storage mart_claim:data tb run data modify storage mart_claim:data tb set value {}
execute unless data storage mart_claim:data teams run data modify storage mart_claim:data teams set value {}
execute unless data storage mart_claim:data pt run data modify storage mart_claim:data pt set value {}
execute unless data storage mart_claim:data invites run data modify storage mart_claim:data invites set value {}
# Teams over their land pool: [{t, until (gametime), w (1-hour reminder sent)}]
execute unless data storage mart_claim:data over run data modify storage mart_claim:data over set value []
execute unless data storage mart_claim:data tnext run data modify storage mart_claim:data tnext set value 1000001
# Live team ids (tids). Worlds from before it existed get it built once, in
# batches over a few ticks (util/tids_migrate); tidsm is the next id to check
# and survives a restart, so an interrupted build carries on (review fix, teams loop 4).
execute unless data storage mart_claim:data tids run data modify storage mart_claim:data tidsm set value 1000001
execute unless data storage mart_claim:data tids run data modify storage mart_claim:data tids set value []
execute if data storage mart_claim:data tidsm run schedule function mart_claim:util/tids_migrate 1t replace
# Region index: built once from the owners' chunk lists (land claimed before
# the index existed would otherwise look like wilderness; review fix, loop 2).
# Review fix (loops 3-4): scheduled and done in batches, so a big rebuild
# can't cut mart:load short or hit the command limit; until it finishes
# (flag rv) ring/any_near assumes claims may be near.
# While the team list is still being built, util/tids_migrate rebuilds the index
# when it is done; a rebuild now would read a partial list and set rv too early
# (review fix, teams loop 5).
# A rebuild already under way carries on instead of starting over, so quick
# reloads can't keep it from ever finishing (stress fix).
execute unless data storage mart_claim:data tidsm unless data storage mart_claim:data rv unless data storage mart_claim:data rebuild run schedule function mart_claim:util/regions_rebuild 1t replace
execute unless data storage mart_claim:data tidsm unless data storage mart_claim:data rv if data storage mart_claim:data rebuild run schedule function mart_claim:util/regions_tick 1t replace
# The migration's rebuild also must not be undercut by an older rv flag.
execute if data storage mart_claim:data tidsm run data remove storage mart_claim:data rv
data modify storage mart_claim:data view set value {}

#> New code may come with new rules: everyone works their rights out again.
function mart_claim:util/bump
