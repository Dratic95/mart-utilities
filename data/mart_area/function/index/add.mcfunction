# mart_area:index/add
# Appends the index entry for mart:tmp ar.
# Boxes (volume selectors span x .. x+dx+1):
#   core  x1 .. x2+1          dx = w = x2 - x1
#   lock  core +/- lock_margin
#   near  core +/- near_margin

data modify storage mart:tmp ie set value {}
data modify storage mart:tmp ie.id set from storage mart:tmp ar.id
data modify storage mart:tmp ie.dim set from storage mart:tmp ar.dim
data modify storage mart:tmp ie.x1 set from storage mart:tmp ar.x1
data modify storage mart:tmp ie.z1 set from storage mart:tmp ar.z1
data modify storage mart:tmp ie.x2 set from storage mart:tmp ar.x2
data modify storage mart:tmp ie.z2 set from storage mart:tmp ar.z2
# Owner and pass rights, used by land claims (pass rights default: use + entities).
data modify storage mart:tmp ie.o set from storage mart:tmp ar.owner
data modify storage mart:tmp ie.pp set value 3
execute if data storage mart:tmp ar.pp run data modify storage mart:tmp ie.pp set from storage mart:tmp ar.pp
execute store result score $x1 mt.tmp run data get storage mart:tmp ar.x1
execute store result score $z1 mt.tmp run data get storage mart:tmp ar.z1
execute store result score $w mt.tmp run data get storage mart:tmp ar.x2
execute store result score $d mt.tmp run data get storage mart:tmp ar.z2
scoreboard players operation $w mt.tmp -= $x1 mt.tmp
scoreboard players operation $d mt.tmp -= $z1 mt.tmp
execute store result storage mart:tmp ie.w int 1 run scoreboard players get $w mt.tmp
execute store result storage mart:tmp ie.d int 1 run scoreboard players get $d mt.tmp

# Lock strip
scoreboard players operation $m mt.tmp = #area.lock mt.cfg
function mart_area:index/grow
execute store result storage mart:tmp ie.lx int 1 run scoreboard players get $gx mt.tmp
execute store result storage mart:tmp ie.lz int 1 run scoreboard players get $gz mt.tmp
execute store result storage mart:tmp ie.lw int 1 run scoreboard players get $gw mt.tmp
execute store result storage mart:tmp ie.ld int 1 run scoreboard players get $gd mt.tmp
# Proximity box
scoreboard players operation $m mt.tmp = #area.near mt.cfg
function mart_area:index/grow
execute store result storage mart:tmp ie.nx int 1 run scoreboard players get $gx mt.tmp
execute store result storage mart:tmp ie.nz int 1 run scoreboard players get $gz mt.tmp
execute store result storage mart:tmp ie.nw int 1 run scoreboard players get $gw mt.tmp
execute store result storage mart:tmp ie.nd int 1 run scoreboard players get $gd mt.tmp

data modify storage mart_area:data index append from storage mart:tmp ie
# Also file it under every 512-block region its near box touches (near/second).
function mart_area:index/bucket_add
