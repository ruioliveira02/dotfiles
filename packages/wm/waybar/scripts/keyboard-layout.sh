#!/bin/bash

layout=$(niri msg -j keyboard-layouts | jq -r '.names[.current_idx]')

case "$layout" in
    *Portuguese*|*Portugal*|*pt*)
        echo '{"text":"󰌌 PT","class":"pt","tooltip":"Português"}'
        ;;
    *English*|*US*|*us*)
        echo '{"text":"󰌌 US","class":"us","tooltip":"English (US)"}'
        ;;
    *)
        echo "{\"text\":\"󰌌 ?\",\"tooltip\":\"$layout\"}"
        ;;
esac
