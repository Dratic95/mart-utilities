execute store result score $b mt.tmp run data get storage mart:tmp qs[0].x1
execute if score $qx mt.tmp < $b mt.tmp run return 0
execute store result score $b mt.tmp run data get storage mart:tmp qs[0].x2
execute if score $qx mt.tmp > $b mt.tmp run return 0
execute store result score $b mt.tmp run data get storage mart:tmp qs[0].z1
execute if score $qz mt.tmp < $b mt.tmp run return 0
execute store result score $b mt.tmp run data get storage mart:tmp qs[0].z2
execute if score $qz mt.tmp > $b mt.tmp run return 0
execute store result score $qhit mt.tmp run data get storage mart:tmp qs[0].id
