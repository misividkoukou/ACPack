#### 指明完就去掉，避免反复使用
scoreboard players set @s trigger.int 1
scoreboard players reset @s trigger

#### 以下为旧版参考
#### tellraw @s [{text: "-----------------------------------------------------", color: red}]
#### tellraw @s [{text: "欢迎使用控制面板   你可以在这里更改很多东西", color: red}]
#### tellraw @s [{text: "下一次想要使用面板请使用: /trigger trigger set 1指令", color: red}]
#### tellraw @s [{text: "[打开tips]", "click_event": {"action": "run_command", "command": "trigger trigger set 2"}, color: green}]
#### tellraw @s [{text: "[关闭tips]", "click_event": {"action": "run_command", "command": "trigger trigger set 3"}, color: green}]

#### 最后一行颜色一致，可以继承初始格式
#### trigger的10到35都预留给display设置用，其他功能请勿使用这些数字，以免冲突 ####

tellraw @s {text:"------------ACPack 功能控制面板--------------",color:"red"}
tellraw @s [{text:"欢迎使用控制面板！",color: "yellow"},{"text":"你可以在这里操作一些数据包的功能。","color":red},{"text":"\n"},{"text":"下一次想要打开面板请使用指令: ",color: red},{"text":"/trigger trigger set 1",color:gold,"click_event":{"action":"copy_to_clipboard","value":"/trigger trigger set 1"},"hover_event":{"action":"show_text","value":"复制到剪贴板"}}]
tellraw @s [{text:"[打开Tips]",bold:true,"click_event":{action:"run_command",command:"trigger trigger set 2"},"hover_event":{"action":"show_text","value":"打开Tips"},"color":green},{"text":"   "},{text:"[关闭Tips]",bold:true,"hover_event":{"action":"show_text","value":"关闭Tips"},"click_event":{action:"run_command",command:"trigger trigger set 3"},"color":green},{"text":"   "},{text:"[清扫掉落物]",bold:true,color:green,click_event:{action:"run_command",command:"trigger trigger set 5"},hover_event:{action:"show_text",value:"启动扫地机"}},{"text":"   "},{text:"[粒子菜单]",click_event:{action:"run_command",command:"trigger trigger set 8"},hover_event:{action:"show_text",value:"打开粒子模式设置菜单"},color:green}]
tellraw @s [{text:"[计分板显示设置]",bold:true,color:aqua,click_event:{action:"run_command",command:"trigger trigger set 6"},hover_event:{action:"show_text",value:"打开计分板显示设置菜单"}},{"text":"   "},{text:"[自杀]",bold:true,"click_event":{action:"run_command",command:"trigger trigger set 7"},"hover_event":{"action":"show_text","value":"<脱离卡死>"},"color":red},{"text":"   "},{text:"[服务器种子]",color:"green",hover_event:{action:"show_text",value:"点击复制"},click_event:{action:"copy_to_clipboard",value:"1861731603229431126"}},{"text":"   "},{text:"[生成下界传送门]",color:"green",hover_event:{action:show_text,value:{text:"请咨询管理获得权限",color:red}},click_event:{action:run_command,command:"trigger trigger set 23"}}]
tellraw @s [{"text":"服务器传送选择",color:yellow},{"text":"\n"},{"text":"[小游戏服]",color:aqua,click_event:{action:run_command,command:"trigger trigger set 9"}}]
tellraw @s {text:"------------------------------------------",color:"red"}

tellraw @s[team=ops] {text:"------------ACPack 管理便利面板----------------",color:"red"}
tellraw @s[team=ops] [{"text":"[开始巡查]","color":"green","hover_event":{"action":"show_text","value":{"text":"服务器将会自动记录你现在的坐标，以便你结束巡查时自动返回","color":"red"}},"click_event":{"action":"run_command","command":"trigger trigger set 21"}},{"text":"   "},{"text":"[结束巡查]","color":"green","hover_event":{"action":"show_text","value":{"text":"这将会使你被传送回原来的地方，辛苦啦","color":"green"}},"click_event":{"action":"run_command","command":"trigger trigger set 22"}}]
tellraw @s[team=ops] {text:"请不要随意使用这些命令",color:red}
tellraw @s[team=ops] [{text:"particle_water",click_event:{action:"copy_to_clipboard",value:"/tag @s add particle_water"},hover_event:{action:"show_text",value:"复制指令到剪贴板"},color:green},{text:"\n"},{text:"particle_flame",click_event:{action:"copy_to_clipboard",value:"/tag @s add particle_flame"},hover_event:{action:"show_text",value:"复制指令到剪贴板"},color:green},{text:"\n"},{text:"particle_note",click_event:{action:"copy_to_clipboard",value:"/tag @s add particle_note"},hover_event:{action:"show_text",value:"复制指令到剪贴板"},color:green}]
