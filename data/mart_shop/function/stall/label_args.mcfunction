# mart_shop:stall/label_args
# Builds mart:tmp lb {id, owner, name, kind, sn} for the label text. The owner's
# name is only used when the registry marked it safe ([A-Za-z0-9_]), because
# it is placed inside JSON text. sn is the second line: the shop's own name
# (checked by owner/rename_check: no double quote, backslash or section sign,
# so it is safe inside the double-quoted label text) or "Shop #<id>".

data modify storage mart:tmp lb set value {name:"",kind:0}
data modify storage mart:tmp lb.id set from storage mart:tmp shop.id
data modify storage mart:tmp lb.owner set from storage mart:tmp shop.owner
execute if data storage mart:tmp shop{admin:1b} run data modify storage mart:tmp lb.kind set value 2
execute if data storage mart:tmp shop{admin:0b} run function mart_shop:stall/label_name with storage mart:tmp lb
function mart_shop:stall/label_default with storage mart:tmp lb
execute if data storage mart:tmp shop.name run data modify storage mart:tmp lb.sn set from storage mart:tmp shop.name
