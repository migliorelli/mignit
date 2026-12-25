set -g desc "flatpak + flathub"
set -g method pacman
set -g id flatpak

# add flathub so the flatpak method works
function after
    mg_run sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
end
