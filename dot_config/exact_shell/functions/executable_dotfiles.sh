# DECMAN
function rebuild(){
    sudo decman --source "$HOME/.config/decman/source.py"
}

function rebuild-diff(){
    sudo decman --dry-run --source "$HOME/.config/decman/source.py"
}
