# Macro args: id.
$data modify storage mart_area:data areas[{id:$(id)}].deals set from storage mart:tmp tg.deals
$data modify storage mart_area:data areas[{id:$(id)}].next_deal set from storage mart:tmp tg.next_deal
