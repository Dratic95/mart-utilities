# Explains why the held coupon can't be used. Input: $cbad.

execute if score $cbad mt.tmp matches 1 run tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"The coupon in your off-hand has already been used or isn't genuine.","color":"red"}]
execute if score $cbad mt.tmp matches 2..3 run tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"The coupon in your off-hand isn't valid here.","color":"red"}]
execute if score $cbad mt.tmp matches 4 run tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"The coupon in your off-hand has expired.","color":"red"}]
tellraw @s ["",{"text":"  Take it out of your off-hand to pay the normal price.","color":"gray"}]
