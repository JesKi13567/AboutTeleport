# 初始化维度表，亦为兼容老版本
scoreboard players set #dim.init jkat.int 1

data modify storage jk:at dim.l set value [0, -1, 1]
data modify storage jk:at dim.n."0" set value "minecraft:overworld"
data modify storage jk:at dim.n."-1" set value "minecraft:the_nether"
data modify storage jk:at dim.n."1" set value "minecraft:the_end"
