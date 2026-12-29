function fish_prompt
    set_color 21a1c8
    if test "$PWD" = "$HOME"
        printf '~'
    else
        printf '%s' (path basename -- "$PWD")
    end
    set_color normal

    set -l branch (git_current_branch)
    if test -n "$branch"
        set_color c08a2f
        printf ' (%s)' "$branch"
        set_color normal
    end

    printf ' '
end
