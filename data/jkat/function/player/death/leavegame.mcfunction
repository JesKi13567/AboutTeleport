scoreboard players reset @s jkat.leavegame
tellraw @s[scores={jkat.mode=1..}] [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.tp_fail.leave_server", interpret: true}]

execute unless score @s jkat.tip.no_guide matches 1 store success score #guide.has jkat.int run clear @s written_book[custom_data~{jkat: ["guide"]}] 0
execute unless score @s jkat.tip.no_guide matches 1 unless score #guide.has jkat.int matches 1 run tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.click.here", interpret: true, color: "yellow", underlined: true, hover_event: {action: "show_text", value: "/trigger jkat.guide"}, click_event: {action: "run_command", command: "/trigger jkat.guide"}}, {storage: "jk:at", nbt: "txt.tellraw.to_get_guide", interpret: true}, " ", {text: "[", color: "gray"}, {storage: "jk:at", nbt: "txt.button.tip.name", interpret: true, color: "gray", click_event: {action: "run_command", command: "/trigger jkat.list set 101"}, hover_event: {action: "show_text", value: {storage: "jk:at", nbt: "txt.button.tip.off.name", interpret: true}}}, {text: "]", color: "gray"}]

function jkat:player/death/_cancel
