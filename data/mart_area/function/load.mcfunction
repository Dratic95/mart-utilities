# mart_area:load
# Restricted areas with paid passes. Idempotent.

scoreboard objectives add areas trigger
scoreboard objectives add areapos trigger
scoreboard objectives add areareview trigger

#> Kiosk entities carry their area id
scoreboard objectives add mt.aid dummy
#> Per-player access cache (cleared every second)
scoreboard objectives add mt.ok_area dummy
# Ticks left of per-tick proximity checks after a pearl, chorus fruit, respawn
# or other sudden arrival (near/sudden).
scoreboard objectives add mt.a_force dummy
# Own ender pearls in flight this tick and last tick (landing detection).
scoreboard objectives add mt.a_pc dummy
scoreboard objectives add mt.a_pp dummy
scoreboard objectives add mt.no_area dummy
#> Last safe position near areas (x100) and its dimension code
scoreboard objectives add mt.sx dummy
scoreboard objectives add mt.sy dummy
scoreboard objectives add mt.sz dummy
scoreboard objectives add mt.sdim dummy
#> Next time an "area is private" message may be shown (gametime)
scoreboard objectives add mt.amsg dummy
#> Moderator preview: seconds left and the area being previewed
scoreboard objectives add mt.preview dummy
scoreboard objectives add mt.prev_id dummy
#> Pass end time of the area the player is standing in (expiry warning)
scoreboard objectives add mt.pu dummy
scoreboard objectives add mt.pu_area dummy

# Ids start at 101 so "/trigger areareview set <id>" never clashes with the
# bare trigger (value 1).
execute unless data storage mart_area:data next_id run data modify storage mart_area:data next_id set value 101
execute unless data storage mart_area:data areas run data modify storage mart_area:data areas set value []
execute unless data storage mart_area:data drafts run data modify storage mart_area:data drafts set value []
data modify storage mart_area:data hot set value []
# The index is rebuilt by mart:config/apply (scheduled); the saved index keeps
# protecting until then.
# Kiosks placed before they carried the area owner (used by land claims).
execute as @e[type=interaction,tag=mt.kiosk] unless score @s mt.owner = @s mt.owner run function mart_area:kiosk/backfill_owner
