# method pacman, set -g ask yes on the program if it should ask stuff
function mg_install_pacman --description 'install from pacman'
    if set -q ask
        mg_run sudo pacman -S --needed $argv
    else
        mg_run sudo pacman -S --needed --noconfirm $argv
    end
end
