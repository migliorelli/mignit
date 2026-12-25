# make a folder and jump into it
function mkcd --description 'mkdir and cd'
    mkdir -p $argv[1]; and cd $argv[1]
end
