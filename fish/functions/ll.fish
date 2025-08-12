function ll --description='alias ll=la -l --smart-group --git-repos --mounts' --wraps=eza
    set -f options --long --smart-group --git-repos --mounts

    if isatty stdout
        set -a options --classify=always --color=always --icons=always --hyperlink=always

        # https://github.com/eza-community/eza/issues/1584
        la $options $argv | string replace -r "(->.+?)$HOME/" '$1~/'
        return $pipestatus[1]
    else
        la $options $argv
    end
end
