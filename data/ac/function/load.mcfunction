#### 加载告知 ####
execute as @a run function ac:info
#### 计分板 ####
# sweeper
scoreboard objectives add sweeper_countdown dummy
scoreboard players set #sweeper sweeper_countdown -1
#first join(gametime判定)
scoreboard objectives add stats.gametime minecraft.custom:play_time
# random的菜
scoreboard objectives remove tips_random
scoreboard objectives add tips_random dummy

scoreboard objectives add first_join dummy "首次加入"

# 仅用于trigger
scoreboard objectives add trigger.int dummy

scoreboard objectives remove trigger
scoreboard objectives add trigger trigger
# particle trigger
scoreboard objectives add trigger.particle.int dummy

scoreboard objectives remove trigger.particle
scoreboard objectives add trigger.particle trigger
#允许使用生成地狱传送门框架
scoreboard objectives add can_use_nether_portal_summon dummy
#tp
scoreboard objectives remove patrol
scoreboard objectives add patrol dummy
scoreboard players set @s patrol 0

scoreboard objectives remove pos_x
scoreboard objectives add pos_x dummy ""

scoreboard objectives remove pos_y
scoreboard objectives add pos_y dummy ""

scoreboard objectives remove pos_z
scoreboard objectives add pos_z dummy ""

# 计分板显示模式: 0=关闭, 1=轮播, 2-7,9-35=固定项, 8=录屏
scoreboard objectives add stats.display_mode dummy

#队伍设置
team add core "[CORE]"
team modify core color aqua
team add bots "[假人]"
team modify bots color gray
team add s.total "[total]"
team modify s.total color light_purple
team add ops "[ADMIN]"
team modify ops color red
team add special "[SPECIAL]"
team modify special color gold
team modify special prefix {text:"❤",color:"red"}
team modify special suffix {text:"❤",color:"red"}



#### 计时器启用 ####
schedule function ac:ticks/300sec 1t replace
schedule function ac:ticks/1tick 1t replace
schedule function ac:ticks/2tick 2t replace
schedule function ac:ticks/1sec 1t replace
