-- logo.lua
-- ASCII logo variants for "cam"
-- Usage: local logos = dofile(vim.fn.stdpath("config") .. "/logo.lua")
-- Generate more: figlet -f <font> cam  |  toilet -f <font> cam
-- Browse fonts:  ls $(brew --prefix)/share/figlet/fonts/*.flf | xargs -I{} basename {} .flf

return {

  -- ── PICKS ─────────────────────────────────────────────────────────────────

  -- isometric1: 3D isometric — most visually distinctive (default)
  isometric1 = [[
      ___           ___           ___
     /\  \         /\  \         /\__\
    /::\  \       /::\  \       /::|  |
   /:/\:\  \     /:/\:\  \     /:|:|  |
  /:/  \:\  \   /::\~\:\  \   /:/|:|__|__
 /:/__/ \:\__\ /:/\:\ \:\__\ /:/ |::::\__\
 \:\  \  \/__/ \/__\:\/:/  / \/__/~~/:/  /
  \:\  \            \::/  /        /:/  /
   \:\  \           /:/  /        /:/  /
    \:\__\         /:/  /        /:/  /
     \/__/         \/__/         \/__/   ]],

  -- isometric3: alternate 3D isometric style
  isometric3 = [[
      ___           ___           ___
     /  /\         /  /\         /__/\
    /  /:/        /  /::\       |  |::\
   /  /:/        /  /:/\:\      |  |:|:\
  /  /:/  ___   /  /:/~/::\   __|__|:|\:\
 /__/:/  /  /\ /__/:/ /:/\:\ /__/::::| \:\
 \  \:\ /  /:/ \  \:\/:/__\/ \  \:\~~\__\/
  \  \:\  /:/   \  \::/       \  \:\
   \  \:\/:/     \  \:\        \  \:\
    \  \::/       \  \:\        \  \:\
     \__\/         \__\/         \__\/   ]],

  -- slant: clean italic lean — great for smaller terminals
  slant = [[
  _________ _____ ___
 / ___/ __ `/ __ `__ \
/ /__/ /_/ / / / / / /
\___/\__,_/_/ /_/ /_/]],

  -- univers: bold clean slab
  univers = [[
 ,adPPYba, ,adPPYYba, 88,dPYba,,adPYba,
a8"     "" ""     `Y8 88P'   "88"    "8a
8b         ,adPPPPP88 88      88      88
"8a,   ,aa 88,    ,88 88      88      88
 `"Ybbd8"' `"8bbdP"Y8 88      88      88]],

  -- larry3d: 3D shadow drop
  larry3d = [[
  ___     __      ___ ___
 /'___\ /'__`\  /' __` __`\
/\ \__//\ \L\.\_/\ \/\ \/\ \
\ \____\ \__/.\_\ \_\ \_\ \_\
 \/____/\/__/\/_/\/_/\/_/\/_/]],

  -- graffiti: urban spray-paint
  graffiti = [[
  ____ _____    _____
_/ ___\\__  \  /     \
\  \___ / __ \|  Y Y  \
 \___  >____  /__|_|  /
     \/     \/      \/]],

  -- starwars: iconic
  starwars = [[
  ______     ___      .___  ___.
 /      |   /   \     |   \/   |
|  ,----'  /  ^  \    |  \  /  |
|  |      /  /_\  \   |  |\/|  |
|  `----./  _____  \  |  |  |  |
 \______/__/     \__\ |__|  |__|]],

  -- broadway: ornate decorative
  broadway = [[
    ,o888888o.           .8.          ,8.       ,8.
   8888     `88.        .888.        ,888.     ,888.
,8 8888       `8.      :88888.       .`8888.   .`8888.
88 8888               . `88888.     ,8.`8888. ,8.`8888.
88 8888              .8. `88888.   ,8'8.`8888,8^8.`8888.
88 8888             .8`8. `88888. ,8' `8.`8888' `8.`8888.
88 8888            .8' `8. `88888.,8'   `8.`88'   `8.`8888.
`8 8888       .8' .8'   `8. `88888,8'     `8.`'     `8.`8888.
   8888     ,88' .888888888. `8888,8'       `8        `8.`8888.
    `8888888P'  .8'       `8. `888'          `         `8.`8888]],

  -- nvscript: flowing elegant script
  nvscript = [[
   ,gggg,    ,gggg,gg   ,ggg,,ggg,,ggg,
  dP"  "Yb  dP"  "Y8I  ,8" "8P" "8P" "8,
 i8'       i8'    ,8I  I8   8I   8I   8I
,d8,_    _,d8,   ,d8b,,dP   8I   8I   Yb,
P""Y8888PPP"Y8888P"`Y88P'   8I   8I   `Y8]],

  -- doh: MASSIVE — best for large terminals
  doh = [[
    cccccccccccccccc  aaaaaaaaaaaaa      mmmmmmm    mmmmmmm
  cc:::::::::::::::c  a::::::::::::a   mm:::::::m  m:::::::mm
 c:::::::::::::::::c  aaaaaaaaa:::::a m::::::::::mm::::::::::m
c:::::::cccccc:::::c           a::::a m::::::::::::::::::::::m
c::::::c     ccccccc    aaaaaaa:::::a m:::::mmm::::::mmm:::::m
c:::::c               aa::::::::::::a m::::m   m::::m   m::::m
c:::::c              a::::aaaa::::::a m::::m   m::::m   m::::m
c::::::c     ccccccca::::a    a:::::a m::::m   m::::m   m::::m
c:::::::cccccc:::::ca::::a    a:::::a m::::m   m::::m   m::::m
 c:::::::::::::::::ca:::::aaaa::::::a m::::m   m::::m   m::::m
  cc:::::::::::::::c a::::::::::aa:::am::::m   m::::m   m::::m
    cccccccccccccccc  aaaaaaaaaa  aaaammmmmm   mmmmmm   mmmmmm]],

  -- toilet mono12: block chars (needs toilet installed)
  mono12 = [[
  ▄█████▄   ▄█████▄  ████▄██▄
 ██▀    ▀   ▀ ▄▄▄██  ██ ██ ██
 ██        ▄██▀▀▀██  ██ ██ ██
 ▀██▄▄▄▄█  ██▄▄▄███  ██ ██ ██
   ▀▀▀▀▀    ▀▀▀▀ ▀▀  ▀▀ ▀▀ ▀▀]],

  -- ── TINY SINGLE-LINE ─────────────────────────────────────────────────────
  tiny = {
    bracket    = "[ c a m ]",
    dots       = "· c · a · m ·",
    arrows     = "» cam «",
    stars      = "✦ cam ✦",
    nerd_code  = " cam",
    nerd_bolt  = " cam",
    nerd_star  = " cam",
    nerd_fire  = " cam",
    nerd_crown = "󰙏 cam",
    nerd_term  = " cam",
    clean      = "cam",
  },

  -- ── UNICODE LETTER STYLES ─────────────────────────────────────────────────
  unicode = {
    bold      = "𝐜𝐚𝐦",
    italic    = "𝘤𝘢𝘮",
    script    = "𝒸𝒶𝓂",
    fraktur   = "𝔠𝔞𝔪",
    double    = "𝕔𝕒𝕞",
    fullwidth = "ｃａｍ",
    circled   = "ⓒⓐⓜ",
    inverted  = "ɔɐɯ",
  },

}
