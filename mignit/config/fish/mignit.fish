# loaded by fish from ~/.config/fish/conf.d/

set -l root $HOME/.local/share/mignit

# let fish autoload our functions
contains -- $root/functions $fish_function_path
or set -a fish_function_path $root/functions

fish_add_path --global $HOME/.local/bin

# shortcuts only matter when you're typing
if status is-interactive
    abbr -a pacin 'sudo pacman -S'
    abbr -a pacrm 'sudo pacman -Rns'
    abbr -a pacs 'pacman -Ss'
    abbr -a v nvim
end
