function lt --description='alias lt=la -T --git-ignore --cachedir-ignore --ignore-submodule-contents --group-directories-last --inspect-archives' --wraps=lez
    la --tree --git-ignore --cachedir-ignore --ignore-submodule-contents --group-directories-last --inspect-archives $argv
end
