
#!/bin/bash

set -e

PALETTE="$HOME/.config/theme/palette.json"
HYPR="$HOME/.config/hypr/modules/colors.lua"
WAYBAR="$HOME/.config/waybar/colors.css"
HYPRLOCK="$HOME/.config/hypr/hyprlock-colors.conf"
ROFI="$HOME/.config/rofi/colors.rasi"
KITTY="$HOME/.config/kitty/colors.conf"
NVIM="$HOME/.config/nvim/lua/theme/colors.lua"
ZSH="$HOME/.config/zsh/colors.zsh"
MAKO="$HOME/.config/mako/colors"
QS_COLORS="$HOME/.config/quickshell/colors.js"
CHILLPILL="$HOME/.cache/chillpill-shell/themes/main.json"
ZATHURA="$HOME/.config/zathura/zathurarc"
    

get() {
    jq -r ".$1" "$PALETTE"
}

bg=$(get bg)
surface=$(get surface)
fg=$(get fg)
orange=$(get orange)
yellow=$(get yellow)
gray=$(get gray)
red=$(get red)
green=$(get green)
blue=$(get blue)
purple=$(get purple)
aqua=$(get aqua)

# Hyprland
cat > "$HYPR" <<EOF
-- Generated from ~/.config/theme/palette.json
local bg = "rgba(${bg}ff)"
local surface = "rgba(${surface}ff)"
local fg = "rgba(${fg}ff)"
local orange = "rgba(${orange}ff)"
local yellow = "rgba(${yellow}ff)"

hl.config({
    general = {
        col = {
            active_border = {
                colors = {orange, yellow},
                angle = 45,
            },
            inactive_border = surface,
        },
    },
})
EOF

# Waybar
cat > "$WAYBAR" <<EOF
/* Generated from ~/.config/theme/palette.json */
@define-color bg #${bg};
@define-color surface #${surface};
@define-color fg #${fg};
@define-color orange #${orange};
@define-color yellow #${yellow};
@define-color gray #${gray};
@define-color red #${red};
@define-color green #${green};
@define-color blue #${blue};
@define-color purple #${purple};
@define-color aqua #${aqua};
EOF

# Hyprlock colors
cat > "$HYPRLOCK" <<EOF
# Generated from palette.json
\$lock_bg = rgb(${bg})
\$lock_surface = rgb(${surface})
\$lock_fg = rgb(${fg})
\$lock_orange = rgb(${orange})
\$lock_yellow = rgb(${yellow})
EOF


# Rofi colors
cat > "$ROFI" <<EOF
/* Generated from palette.json */

* {
    bg: #${bg};
    surface: #${surface};
    fg: #${fg};
    orange: #${orange};
    yellow: #${yellow};
    gray: #${gray};
    red: #${red};
    green: #${green};
    blue: #${blue};
    purple: #${purple};
    aqua: #${aqua};
}
EOF


# Kitty colors
cat > "$KITTY" <<EOF
# Generated from palette.json

background #${bg}
foreground #${fg}
selection_background #${yellow}
selection_foreground #${bg}
cursor #${orange}
cursor_text_color #${bg}

color0  #${bg}
color1  #${red}
color2  #${green}
color3  #${yellow}
color4  #${blue}
color5  #${purple}
color6  #${aqua}
color7  #${fg}
color8  #${gray}
color9  #${red}
color10 #${green}
color11 #${yellow}
color12 #${blue}
color13 #${purple}
color14 #${aqua}
color15 #${fg}
EOF


# Neovim colors
cat > "$NVIM" <<EOF
-- Generated from palette.json
return {
    bg = "#${bg}",
    surface = "#${surface}",
    fg = "#${fg}",
    orange = "#${orange}",
    yellow = "#${yellow}",
    gray = "#${gray}",
    red = "#${red}",
    green = "#${green}",
    blue = "#${blue}",
    purple = "#${purple}",
    aqua = "#${aqua}",
}
EOF

# Zsh colors
cat > "$ZSH" <<EOF
# Generated from palette.json
ZSH_BG="#${bg}"
ZSH_SURFACE="#${surface}"
ZSH_FG="#${fg}"
ZSH_ORANGE="#${orange}"
ZSH_YELLOW="#${yellow}"
ZSH_GRAY="#${gray}"
ZSH_RED="#${red}"
ZSH_GREEN="#${green}"
EOF


# Mako colors
cat > "$MAKO" <<EOF
# Generated from palette.json
background-color=#${bg}
text-color=#${fg}
border-color=#${yellow}
progress-color=#${orange}
EOF


# Quickshell colors
mkdir -p "$HOME/.config/quickshell"

cat > "$QS_COLORS" <<EOF
// Generated from ~/.config/theme/palette.json
.pragma library

// BASE PALETTE
var bg = "#${bg}"
var surface = "#${surface}"
var fg = "#${fg}"
var orange = "#${orange}"
var yellow = "#${yellow}"
var gray = "#${gray}"
var red = "#${red}"
var green = "#${green}"
var blue = "#${blue}"
var purple = "#${purple}"
var aqua = "#${aqua}"

// MAIN
var border = surface
var accent = orange
var danger = red
var bttnbg = surface
var text = fg
var subText = gray

// GRID BUTTONS
var gridBttn_on_bg = orange
var gridBttn_on_ttl = bg
var gridBttn_on_subt = surface

var gridBttn_off_bg = surface
var gridBttn_off_ttl = fg
var gridBttn_off_subt = gray

var gridBttn_disc_bg = red
var gridBttn_disc_ttl = bg
var gridBttn_disc_subt = surface

// WIDGETS
var widget = surface
var coverArt = bg

// BATTERY
var battNormal = accent
var battCharging = green
var battLow = red
var battText = fg

// BACKGROUND GRADIENTS
var gradientTop = bg
var gradientBottom = bg
EOF


# CHILLPILL Colors
CHILLPILL="$HOME/.cache/chillpill-shell/themes/main.json"

mkdir -p "$(dirname "$CHILLPILL")"

cat > "$CHILLPILL" <<EOF
{
  "bg": "#${bg}",
  "bg1": "#${bg}",
  "bg2": "#${surface}",
  "bg3": "#${surface}",
  "bg4": "#${surface}",
  "bg5": "#${gray}",
  "bg6": "#${gray}",
  "bg7": "#${gray}",
  "bg8": "#${gray}",
  "bg9": "#${gray}",
  "bgD": "#${bg}",
  "bgD1": "#${bg}",

  "fg": "#${fg}",
  "fg1": "#${fg}",
  "fg2": "#${fg}",
  "fg3": "#${gray}",
  "fg4": "#${gray}",
  "fg5": "#${gray}",
  "fg6": "#${gray}",
  "fg7": "#${gray}",
  "fg8": "#${gray}",
  "fgL": "#${fg}",
  "fgMuted": "#444444",
  "sliderBg": "#${fg}",
  "fg3D": "#${gray}",
  "fg4D": "#${gray}",

  "borderBg": "#${gray}",
  "borderBg1": "#${surface}",
  "borderBg2": "#${surface}",
  "borderBg3": "#${bg}",
  "borderBg4": "#${bg}",
  "borderBgFocus": "#${orange}",
  "borderBgFocus1": "#${yellow}",

  "focusBg": "#${surface}",
  "focusBg1": "#${surface}",
  "focusBgD": "#${bg}",
  "focusBgL": "#${surface}",
  "focusFg": "#${fg}",
  "focusFg1": "#${fg}",
  "focusFg2": "#${gray}",

  "ok": "#${green}",
  "okShell": "#${green}",
  "warnMed": "#${yellow}",
  "warning": "#${yellow}",
  "danger": "#${red}",
  "deleting": "#${red}",
  "mutedFg": "#${gray}",
  "mutedFgSlider": "#${gray}",
  "accent": "#${orange}",

  "netFg": "#${blue}",
  "netFgOff": "#${gray}",
  "netConnected": "#${blue}",
  "netConnectedFg": "#${fg}",
  "netFail": "#${red}",
  "netBtn": "#${blue}",
  "netBtnHover": "#${aqua}",
  "btDeviceOff": "#${gray}",
  "vpnFg": "#${green}",
  "vpnOkFg": "#${green}",
  "ipFg": "#${blue}",

  "ccActiveBg": "#${surface}",
  "ccActiveBg2": "#${surface}",
  "ccDndBg": "#${surface}",
  "ccActiveFg": "#${blue}",
  "ccDndFg": "#${fg}",
  "timerFg": "#${blue}",
  "burstFg": "#${orange}",
  "timerRunningFg": "#${aqua}",
  "burstPalette": [
    "#${orange}",
    "#${red}",
    "#${yellow}",
    "#${blue}",
    "#${purple}",
    "#${green}"
  ],

  "powerLock": "#${blue}",
  "powerSleep": "#${purple}",
  "powerLogout": "#${yellow}",
  "powerRestart": "#${orange}",
  "powerShutdown": "#${red}",
  "powerLogoutPending": "#${yellow}",
  "powerRestartConfirm": "#${orange}",
  "powerLogoutConfirm": "#${yellow}",

  "weatherText": "#${fg}",
  "weatherCondition": "#${gray}",
  "weatherTemp": "#${fg}",
  "weatherDay": "#${gray}",
  "weatherFeels": "#${orange}",
  "weatherHumidity": "#${blue}",
  "weatherWind": "#${green}",
  "weatherSunrise": "#${yellow}",
  "weatherSunset": "#${orange}",
  "weatherClear": "#${yellow}",
  "weatherCloudy": "#${gray}",
  "weatherRain": "#${blue}",
  "weatherThunder": "#${yellow}",
  "weatherSnow": "#${aqua}",

  "notificationFg": "#${fg}",
  "notifFg": "#${orange}",
  "dateFg": "#${gray}",
  "todayFg": "#${red}",
  "calendarBg": "#${bg}",
  "osdBarBg": "#${surface}",
  "scrollIdle": "#${gray}",
  "scrollHover": "#${blue}",
  "scrollPressed": "#${aqua}",
  "wsActiveBg": "#${orange}",
  "wsInactiveBg": "#${fg}",
  "wsActiveFg": "#${fg}",
  "wsInactiveFg": "#${gray}",
  "rowBg": "#${surface}",
  "heroBg": "#${bg}",
  "toggleOffBg": "#${surface}",
  "notifHeaderBg": "#${surface}",
  "clearAllBg": "#${surface}",
  "clearAllBgHover": "#${bg}",

  "coverArtGlowShadow": "#${purple}"
}
EOF


# Zathura
mkdir -p "$(dirname "$ZATHURA")"

cat > "$ZATHURA" <<EOF
# Generated from ~/.config/theme/palette.json

# General
set default-bg "#${bg}"
set default-fg "#${fg}"

# Statusbar
set statusbar-bg "#${surface}"
set statusbar-fg "#${fg}"

# Inputbar
set inputbar-bg "#${surface}"
set inputbar-fg "#${fg}"

# Completion
set completion-bg "#${bg}"
set completion-fg "#${fg}"
set completion-group-bg "#${surface}"
set completion-group-fg "#${gray}"
set completion-highlight-bg "#${orange}"
set completion-highlight-fg "#${bg}"

# Highlights
set highlight-color "#${yellow}"
set highlight-active-color "#${orange}"

# Notifications
set notification-bg "#${surface}"
set notification-fg "#${fg}"
set notification-error-bg "#${red}"
set notification-error-fg "#${bg}"
set notification-warning-bg "#${yellow}"
set notification-warning-fg "#${bg}"

# PDF Recoloring
set recolor true
set recolor-darkcolor "#${fg}"
set recolor-lightcolor "#${bg}"
set recolor-keephue false
set recolor-reverse-video false
EOF


echo "Theme files generated successfully."

