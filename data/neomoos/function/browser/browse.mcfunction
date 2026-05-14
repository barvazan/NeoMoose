$scoreboard players set @s browser_page $(page)

# calculate what plots go on this page
scoreboard players set $const_17 var 17
$scoreboard players set $browse_math var $(page)
scoreboard players operation $browse_math var *= $const_17 var
scoreboard players remove $browse_math var 17

# navigation arrows
execute unless score @s browser_page matches 1 run item replace block 0 32 0 container.18 with spectral_arrow[item_name={color:"light_purple",text:"previous page"},custom_data={neobrowser:left,neoui:true}]
execute if score @s browser_page matches 1 run item replace block 0 32 0 container.18 with gray_stained_glass_pane[item_name="",custom_data={neobrowser:empty,neoui:true}]
item replace block 0 32 0 container.19 with gray_stained_glass_pane[item_name="",custom_data={neobrowser:empty,neoui:true}]
item replace block 0 32 0 container.19 with gray_stained_glass_pane[item_name="",custom_data={neobrowser:empty,neoui:true}]
item replace block 0 32 0 container.20 with gray_stained_glass_pane[item_name="",custom_data={neobrowser:empty,neoui:true}]
item replace block 0 32 0 container.21 with gray_stained_glass_pane[item_name="",custom_data={neobrowser:empty,neoui:true}]
item replace block 0 32 0 container.22 with gray_stained_glass_pane[item_name="",custom_data={neobrowser:empty,neoui:true}]
item replace block 0 32 0 container.23 with gray_stained_glass_pane[item_name="",custom_data={neobrowser:empty,neoui:true}]
item replace block 0 32 0 container.24 with gray_stained_glass_pane[item_name="",custom_data={neobrowser:empty,neoui:true}]
item replace block 0 32 0 container.25 with gray_stained_glass_pane[item_name="",custom_data={neobrowser:empty,neoui:true}]
execute unless score @s browser_page matches 2147483647 run item replace block 0 32 0 container.26 with spectral_arrow[item_name={color:"light_purple",text:"next page"},custom_data={neobrowser:right,neoui:true}]

# plots on this page
function neomoos:browser/prep_load_slot {slot:0}
function neomoos:browser/prep_load_slot {slot:1}
function neomoos:browser/prep_load_slot {slot:2}
function neomoos:browser/prep_load_slot {slot:3}
function neomoos:browser/prep_load_slot {slot:4}
function neomoos:browser/prep_load_slot {slot:5}
function neomoos:browser/prep_load_slot {slot:6}
function neomoos:browser/prep_load_slot {slot:7}
function neomoos:browser/prep_load_slot {slot:8}
function neomoos:browser/prep_load_slot {slot:9}
function neomoos:browser/prep_load_slot {slot:10}
function neomoos:browser/prep_load_slot {slot:11}
function neomoos:browser/prep_load_slot {slot:12}
function neomoos:browser/prep_load_slot {slot:13}
function neomoos:browser/prep_load_slot {slot:14}
function neomoos:browser/prep_load_slot {slot:15}
function neomoos:browser/prep_load_slot {slot:16}
function neomoos:browser/prep_load_slot {slot:17}

# open ui
tellraw @s [{bold:true,italic:true,text:"NeoBrowser"},{"block":"0 32 0","nbt":""}]
