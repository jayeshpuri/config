# Fastfetch art variants — Berserk rice
# Usage:
#   fastfetch             -> default (currently same as -behelit)
#   fastfetch -fox         -> old fox/crow art, original magenta/cyan colors
#   fastfetch -behelit      -> "Sign of Sacrifice" symbol, red/white theme
#   fastfetch -sacrifice    -> the other Sign of Sacrifice art (downsampled
#                              2x from the original so it doesn't crumble),
#                              red/white theme
#   fastfetch <anything else> -> passed straight through to the real binary
fastfetch() {
    case "$1" in
        -fox)
            command fastfetch --config "$HOME/.config/fastfetch/config-fox.jsonc"
            ;;
        -behelit)
            command fastfetch --config "$HOME/.config/fastfetch/config-behelit.jsonc"
            ;;
        -sacrifice)
            command fastfetch --config "$HOME/.config/fastfetch/config-sacrifice.jsonc"
            ;;
        *)
            command fastfetch "$@"
            ;;
    esac
}
