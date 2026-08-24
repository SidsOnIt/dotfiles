local wezterm=require("wezterm")
local config=wezterm.config_builder()
config.front_end="OpenGL"
config.prefer_egl=true
config.window_background_opacity=0.85
config.default_prog={"nu"}
config.default_cwd=wezterm.home_dir.."/Hub/"
config.window_padding={left=12,right=12,top=12,bottom=0}
config.window_decorations="RESIZE"
config.use_fancy_tab_bar=false
config.tab_bar_at_bottom=false
config.show_new_tab_button_in_tab_bar=true
config.show_tab_index_in_tab_bar=true
config.tab_max_width=16
config.colors={tab_bar={background="#1a1b26",active_tab={bg_color="#292e42",fg_color="#c0caf5",intensity="Bold"},inactive_tab={bg_color="#1a1b26",fg_color="#565f89"},inactive_tab_hover={bg_color="#20222c",fg_color="#7aa2f7"},new_tab={bg_color="#1a1b26",fg_color="#565f89"},new_tab_hover={bg_color="#20222c",fg_color="#7aa2f7"}}}
wezterm.on("format-tab-title",function(tab,tabs,panes,config,hover,max_width)
	local title=tab.tab_title
	if not title or #title==0 then title=tab.active_pane.title end
	title=wezterm.truncate_right(title,max_width-4)
	local prefix=tab.is_active and "● " or "  "
	return{{Text=" "..prefix..title.."    "}}
end)
config.status_update_interval=60000
wezterm.on("update-right-status",function(window,pane)
	window:set_right_status(wezterm.format({{Foreground={Color="#7aa2f7"}},{Text=wezterm.strftime("%I:%M %p")}}))
end)
config.keys={
	{key="9",mods="CTRL",action=wezterm.action.ShowTabNavigator},
	{key="[",mods="CTRL",action=wezterm.action.SplitVertical{domain="CurrentPaneDomain"}},
	{key="]",mods="CTRL",action=wezterm.action.SplitHorizontal{domain="CurrentPaneDomain"}},
	{key="LeftArrow",mods="CTRL",action=wezterm.action.AdjustPaneSize{"Left",4}},
	{key="RightArrow",mods="CTRL",action=wezterm.action.AdjustPaneSize{"Right",4}},
	{key="UpArrow",mods="CTRL",action=wezterm.action.AdjustPaneSize{"Up",4}},
	{key="DownArrow",mods="CTRL",action=wezterm.action.AdjustPaneSize{"Down",4}},
	{key="LeftArrow",mods="CTRL|SHIFT",action=wezterm.action.ActivatePaneDirection("Left")},
	{key="RightArrow",mods="CTRL|SHIFT",action=wezterm.action.ActivatePaneDirection("Right")},
	{key="UpArrow",mods="CTRL|SHIFT",action=wezterm.action.ActivatePaneDirection("Up")},
	{key="DownArrow",mods="CTRL|SHIFT",action=wezterm.action.ActivatePaneDirection("Down")},
}
return config
