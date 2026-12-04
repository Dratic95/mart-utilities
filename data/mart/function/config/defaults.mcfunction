# mart:config/defaults
# -----------------------------------------------------------------------------
# Default settings. Times are in seconds of server running time.
# Admins change values with, for example:
#   /data modify storage mart:config settings.tp.warmup set value 5
#   /function mart:config/apply
# -----------------------------------------------------------------------------

data modify storage mart:tmp defaults set value {\
  version:1,\
  server:{raise_command_limit:1b,border_center_x:0,border_center_z:0},\
  modules:{tp:1b,bank:1b,shop:1b,area:1b,claim:1b},\
  tp:{request_timeout:60,tpa_cooldown:30,rtp_cooldown:300,warmup:3,home_slots:3,\
      rtp_min:500,rtp_max:5000,rtp_center_x:0,rtp_center_z:0,rtp_attempts:5,\
      rtp_nether:1b,rtp_end:0b},\
  bank:{diamond_value:1,block_value:9,netherite_value:10,netherite_block_value:90,max_balance:1000000000,history_size:10,baltop_cache:300},\
  shop:{per_player:5,listings:16,max_stock:1728,max_price:1000000,max_buy:64,\
        page_size:8,coupons_per_owner:50,buyback_window:86400,use_range:12},\
  area:{max_size:64,per_player:1,lock_margin:6,near_margin:16},\
  claim:{free_chunks:9,max_chunks:100,chunk_price:10,border:4,neighbor_consent:1b,\
         overworld:1b,nether:1b,end:1b,trust_limit:50,team_size:8,team_grace_hours:48}\
}
