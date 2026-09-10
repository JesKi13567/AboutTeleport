scoreboard players reset #tpr.d jkat.int
execute if dimension the_nether run scoreboard players set #tpr.d jkat.int -1

$execute if score #tpr.d jkat.int matches -1 store success score #tpr.success jkat.int run spreadplayers ~$(x) ~$(z) 1 100 under 120 true @s
$execute unless score #tpr.d jkat.int matches -1 store success score #tpr.success jkat.int run spreadplayers ~$(x) ~$(z) 1 100 true @s

# 成功 / 失败提示
$execute if score #tpr.success jkat.int matches 1 run tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.tpa.success", interpret: true}, "\n", {storage: "jk:at", nbt: "txt.tellraw.offset", interpret: true}, {storage: "jk:at", nbt: "txt.char.colon", interpret: true}, {text: "$(x), $(z)", color: "yellow"}]
execute if score #tpr.success jkat.int matches 0 run tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.tpr.fail", interpret: true, color: "red"}]
