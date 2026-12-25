# method flatpak, ids look like org.videolan.VLC
function mg_install_flatpak --description 'install from flathub'
    mg_run flatpak install -y flathub $argv
end
