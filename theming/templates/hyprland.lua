-- Source: theming/templates/hyprland.lua. Make changes there; set-wall overwrites generated copies.
hl.config({
    general = {
        col = {
            active_border = "rgba({{colors.primary.default.hex_stripped}}bb)",
            inactive_border = "rgba({{colors.outline_variant.default.hex_stripped}}aa)",
        },
    },
})
