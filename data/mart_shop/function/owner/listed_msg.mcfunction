# Macro args: iid, ns, path, price, stock, slot.
$tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Listed ","color":"gray"},{"translate":"item.$(ns).$(path)","fallback":"%s","with":[{"translate":"block.$(ns).$(path)","fallback":"$(iid)"}],"color":"white"},{"text":" for $(price) MB each with $(stock) in stock.","color":"gray"}]
