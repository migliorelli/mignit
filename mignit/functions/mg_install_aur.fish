# method aur, asks stuff so you can read the pkgbuild first
function mg_install_aur --description 'install from aur'
    mg_run paru -S --needed $argv
end
