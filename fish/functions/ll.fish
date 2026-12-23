function ll --description='alias ll=la -l' --wraps=lez
    set -f options --long

    if isatty stdout
        set -a options --classify=always --color=always --icons=always --hyperlink=always

        # https://github.com/eza-community/eza/issues/1584
        la $options $argv | string replace -r "(->.+?)$HOME/" '$1~/'
        return $pipestatus[1]
    else
        la $options $argv
    end
end
