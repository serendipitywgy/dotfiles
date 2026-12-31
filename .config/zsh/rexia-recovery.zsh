# Keep the shell's tty settings (notably ISIG for Ctrl+C) across child exits.
ttyctl -f

_rexia_restore_prompt() {
    # Mouse, focus and color reports; alternate screen; keyboard and cursor.
    # Save the current screen's cursor before 1049l: Rex also restores it
    # when already on the main screen, which would overwrite recent output.
    printf '\e[?1000l\e[?1002l\e[?1003l\e[?1006l\e[?1004l\e[?2031l\e7\e[?1049l\e[<1u\e[=0u\e[?25h' > /dev/tty
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _rexia_restore_prompt
