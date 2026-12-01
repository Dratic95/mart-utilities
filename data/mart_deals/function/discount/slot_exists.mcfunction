# Returns 1 if the loaded shop (tg) has listing args.slot. (The inner call is
# returned so "execute if function" sees its result.)
return run function mart_deals:discount/slot_exists_m with storage mart:tmp args
