# --- History ---
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt APPEND_HISTORY
setopt SHARE_HISTORY

# --- Fastfetch ---
fastfetch

# --- Starship Prompt ---
eval "$(starship init zsh)"

# --- Aliases ---
alias ls='eza --icons'
alias ll='eza --icons -l'
alias la='eza --icons -la'
alias matrix='cmatrix -C magenta'
alias tree='cbonsai -l -b 2'
alias aquarium='asciiquarium'

# --- Fun Aliases ---
# This runs the Hollywood hacker screen inside a light Podman container
alias hacker='podman run -it --rm ghcr.io/dustin/hollywood'

# This points to your Rust pipes (make sure you ran the cargo install from earlier)
alias pipes='~/.cargo/bin/pipes-rs'

# This gives you a beautiful minimalist weather report
alias weather='curl wttr.in/Lahore?0'

# --- The Fun Menu ---
fun() {
    clear
    echo "--- 󱜙 Terminal Fun Menu 󱜙 ---"
    echo "1:Matrix  2:Pipes  3:Weather  4:Btop"
    echo "5:Bonsai  6:Map    7:Hacker   q:Exit"
    echo -n "Select an option: "
    read -k 1 opt
    echo "" # Add a newline

    case $opt in
        1) cmatrix -C magenta ;;
        2) pipes-rs ;;
        3) curl -s "wttr.in/Lahore?m" ;;
        4) btop ;;
        5) cbonsai -l -b 2 ;;
        6) telnet mapscii.me ;;
        7) ~/hacker.sh ;;
        q) return ;;
    esac
}
export PATH="$HOME/.cargo/bin:$PATH"

alias hollywood='~/hollywood.sh'

eval "$(starship init zsh)"

alias disk='du -sh * | sort -h'
alias lab='bash ~/lab.sh'
alias lab='bash /home/faizankhan/lab.sh'
alias push='~/push.sh'
alias zen='flatpak run io.github.zen_browser.zen'

# Added by LM Studio CLI (lms)
export PATH="$PATH:/home/faizankhan/.lmstudio/bin"
# End of LM Studio CLI section

export PATH=~/.npm-global/bin:$PATH
export PATH=~/.npm-global/bin:$PATH

# opencode
export PATH=/home/faizankhan/.opencode/bin:$PATH
export GEMINI_API_KEY="PASTE_YOUR_KEY_HERE"
export GEMINI_API_KEY="your-key-here"

. "$HOME/.local/bin/env"

# ===== Dark Mode Override Rules =====
export QT_QPA_PLATFORMTHEME=gtk2
export QT_STYLE_OVERRIDE=Adwaita-Dark
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
# Force Rofi to ALWAYS inject your premium rounded dark theme layout
alias rofi='rofi -theme ~/.config/rofi/themes/rounded-nord-dark.rasi'

# Optimized Yazi Shell Smart Wrapper
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(cat "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}
