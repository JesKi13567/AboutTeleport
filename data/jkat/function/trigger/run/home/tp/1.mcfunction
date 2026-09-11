$execute store result storage jk:at score.id int 1 run scoreboard players get @s jkat.home.d.$(n)
function jkat:trigger/dim/load with storage jk:at score
data modify storage jk:at pos.d set from storage jk:at dim.d
$execute store result storage jk:at pos.x int 1 run scoreboard players get @s jkat.home.x.$(n)
$execute store result storage jk:at pos.y int 1 run scoreboard players get @s jkat.home.y.$(n)
$execute store result storage jk:at pos.z int 1 run scoreboard players get @s jkat.home.z.$(n)
$execute store result storage jk:at pos.rx int 1 run scoreboard players get @s jkat.home.rx.$(n)
$execute store result storage jk:at pos.ry int 1 run scoreboard players get @s jkat.home.ry.$(n)

function jkat:trigger/run/tp_real with storage jk:at pos
$tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.home.ed", interpret: true}, {text: " $(n)", color: "yellow"}, {storage: "jk:at", nbt: "txt.char.exclamation", interpret: true}]
