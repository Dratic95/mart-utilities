# Context: as the label text display. Input: mart:tmp lb.
execute if data storage mart:tmp lb{kind:0} run function mart_shop:stall/label_plain with storage mart:tmp lb
execute if data storage mart:tmp lb{kind:1} run function mart_shop:stall/label_named with storage mart:tmp lb
execute if data storage mart:tmp lb{kind:2} run function mart_shop:stall/label_admin with storage mart:tmp lb
