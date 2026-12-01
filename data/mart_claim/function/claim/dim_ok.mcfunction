# 1 if the config allows claims in dimension $dc.
execute if score $dc mt.tmp matches 1 if score #cl.ow mt.cfg matches 1 run return 1
execute if score $dc mt.tmp matches 2 if score #cl.nether mt.cfg matches 1 run return 1
execute if score $dc mt.tmp matches 3 if score #cl.end mt.cfg matches 1 run return 1
return 0
