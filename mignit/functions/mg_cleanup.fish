# remove orphan packages and old cache
function mg_cleanup --description 'clean orphans and cache'
    set -l orphans (pacman -Qtdq)

    # not using --noconfirm, check the list before saying yes
    if set -q orphans[1]
        sudo pacman -Rns $orphans
    end

    # keeps the last 3 versions of each package
    sudo paccache -r
end
