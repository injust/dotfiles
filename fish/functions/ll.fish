function ll --description='alias ll=la -l --smart-group --git-repos --mounts' --wraps=eza
    la --long --smart-group --git-repos --mounts $argv
end
