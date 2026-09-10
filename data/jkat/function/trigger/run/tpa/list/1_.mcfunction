scoreboard players reset #tpa.order jkat.int
scoreboard players set @a[gamemode=!spectator] jkat.list.ed 0
data remove storage jk:at tpa
data modify storage jk:at tpa.txt_tpa set from storage jk:at txt.button.tpa.type.tpa
data modify storage jk:at tpa.txt_tpahere set from storage jk:at txt.button.tpa.type.tpahere
data modify storage jk:at tpa.dialog set from storage jk:at txt.dialog
summon text_display ~ ~ ~ {Tags: ["jkat", "tpa_list"]}
function jkat:trigger/run/tpa/list/1
kill @e[type=text_display, tag=jkat, tag=tpa_list]
