# update everything, paru covers repos and aur
function mg_update --description 'full system update'
    if type -q paru
        paru -Syu; or return
    else
        sudo pacman -Syu; or return
    end

    if type -q flatpak
        flatpak update
    end
end
