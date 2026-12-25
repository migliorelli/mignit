#!/usr/bin/env fish

# only puts mignit in place, installing programs is up to you

set -l repo (path dirname (path resolve (status filename)))
set -l dest $HOME/.local/share/mignit
set -l bin $HOME/.local/bin
set -l confd $HOME/.config/fish/conf.d

# use the functions straight from the repo
set -p fish_function_path $repo/mignit/functions

mg_run mkdir -p $dest $bin $confd; or exit 1

# wipe our folders first so deleted files don't stick around
mg_run rm -rf $dest/{functions,programs,bin,config}; or exit 1
mg_run cp -a $repo/mignit/. $dest/; or exit 1
mg_run chmod +x $dest/bin/mignit; or exit 1

# link the command and fish config
mg_run ln -sfn $dest/bin/mignit $bin/mignit; or exit 1
mg_run ln -sfn $dest/config/fish/mignit.fish $confd/mignit.fish; or exit 1

mg_msg "Done, open a new terminal and run: mignit list"
