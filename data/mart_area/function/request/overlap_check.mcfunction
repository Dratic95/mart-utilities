# Two boxes overlap unless one lies fully beside the other on x or z.
execute store result score $b mt.tmp run data get storage mart:tmp ov[0].x2
execute if score $b mt.tmp < $rx1 mt.tmp run return 0
execute store result score $b mt.tmp run data get storage mart:tmp ov[0].x1
execute if score $b mt.tmp > $rx2 mt.tmp run return 0
execute store result score $b mt.tmp run data get storage mart:tmp ov[0].z2
execute if score $b mt.tmp < $rz1 mt.tmp run return 0
execute store result score $b mt.tmp run data get storage mart:tmp ov[0].z1
execute if score $b mt.tmp > $rz2 mt.tmp run return 0
execute store result score $ohit mt.tmp run data get storage mart:tmp ov[0].id
