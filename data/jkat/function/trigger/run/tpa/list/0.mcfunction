# 玩家列表
execute as @s[scores={jkat.list=1}] run function jkat:trigger/run/tpa/list/1_

# 地标列表
execute as @s[scores={jkat.list=2}] run function jkat:trigger/run/warp/list/0

# 重进提示
execute as @s[scores={jkat.list=101}] run tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.button.tip.off.ed", interpret: true}]
scoreboard players set @s[scores={jkat.list=101}] jkat.tip.no_guide 1

scoreboard players reset @s jkat.list
