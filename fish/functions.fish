function checkout
    if git show-ref --verify --quiet "refs/heads/$argv[1]"
        git checkout "$argv[1]"
    else
        git checkout -b "$argv[1]"
    end
end

function dex
    if not set -q argv[1]; or test -z "$argv[1]"
        echo 'Usage: dex <partial_container_name>'
        return 1
    end

    set -l containers (docker ps --format '{{.Names}}' | grep -- "$argv[1]")
    switch (count $containers)
        case 0
            printf "No container found matching '%s'\n" "$argv[1]"
        case 1
            docker exec -it "$containers[1]" bash
        case '*'
            printf "Multiple containers match '%s':\n" "$argv[1]"
            printf '%s\n' $containers
    end
end

function lst
    set -l depth 1
    if set -q argv[1]; and test -n "$argv[1]"
        set depth "$argv[1]"
    end
    lsd --tree --depth "$depth"
end

function lat
    set -l depth 1
    if set -q argv[1]; and test -n "$argv[1]"
        set depth "$argv[1]"
    end
    lsd -A --tree --depth "$depth"
end

function git_current_branch
    git symbolic-ref --quiet --short HEAD 2>/dev/null
    or git rev-parse --short HEAD 2>/dev/null
end

function gpu
    set -l branch (git_current_branch)
    or return
    git push --set-upstream origin "$branch" $argv
end

function cdr
    set -l root (git rev-parse --show-toplevel)
    or return
    cd "$root"
end

function gpt
    set -l latest_tag (git describe --tags --abbrev=0 2>/dev/null)
    if test -z "$latest_tag"
        echo 'No local tags found.'
        return 1
    end

    git ls-remote --exit-code --tags origin "refs/tags/$latest_tag" >/dev/null
    switch $status
        case 0
            printf "Tag '%s' is already on origin.\n" "$latest_tag"
        case 2
            git push origin tag "$latest_tag"
        case '*'
            return 1
    end
end

function gdlb
    set -l branches (git branch --merged develop)
    or return
    set branches (printf '%s\n' $branches | grep -vE '^$|^[*+]|^[[:space:]]*(develop|master)$' | string trim)
    if not set -q branches[1]
        echo 'No local branches merged into develop found.'
    else if contains -- -f $argv[1]
        git branch -d $branches
    else
        printf 'Local branches merged into develop that would be deleted:\n'
        printf '%s\n' $branches
        printf '\nRun with -f to delete them.\n'
    end
end

function gdrb
    set -l branches (git branch -r --merged origin/develop --format='%(refname:strip=3)' --list 'origin/*')
    or return
    set branches (printf '%s\n' $branches | grep -vE '^(HEAD|develop|master)?$')
    if not set -q branches[1]
        echo 'No remote branches merged into develop found.'
    else if contains -- -f $argv[1]
        for branch in $branches
            git push origin --delete "$branch"
            or return
        end
    else
        printf 'Remote branches merged into develop that would be deleted:\n'
        printf '%s\n' $branches
        printf '\nRun with -f to delete them.\n'
    end
end

function restic-browser
    /bin/bash -c 'set -a; source "$1" && open -a Restic-Browser' bash "$HOME/.config/vaultwarden-restic/r2.env"
end

function restic-browser-s3
    /bin/bash -c 'set -a; source "$1" && open -a Restic-Browser' bash "$HOME/.config/vaultwarden-restic/s3.env"
end

function optimize_mov
    if not set -q argv[2]; or test -z "$argv[1]"; or test -z "$argv[2]"
        echo 'Usage: optimize_mov input.mov output.mp4'
        return 1
    end

    ffmpeg -i "$argv[1]" -vcodec libx264 -crf 23 -acodec aac "$argv[2]"
end

function mtest
    if set -q argv[1]
        printf 'Run mtest without arguments and enter the MySQL URL at the prompt.\n' >&2
        return 1
    end

    python3 -c '
import os
import shutil
import subprocess
import sys
from urllib.parse import unquote, urlsplit

try:
    # Read directly from stdin so Fish does not retain the URL in read history.
    url = urlsplit(input("MySQL URL: " if sys.stdin.isatty() else ""))
    if (url.scheme != "mysql" or url.username is None or url.password is None
            or url.hostname is None or url.port is None or not 1 <= url.port <= 65535
            or url.path.count("/") != 1 or not url.path[1:]
            or url.query or url.fragment):
        raise ValueError("Invalid MySQL URL")

    client = shutil.which("mysql") or next(
        (path for path in ("/opt/homebrew/opt/mysql-client/bin/mysql",
                           "/usr/local/opt/mysql-client/bin/mysql") if os.path.isfile(path)),
        "mysql",
    )
    env = dict(os.environ, MYSQL_PWD=unquote(url.password))
    result = subprocess.run(
        [client, "--no-defaults", "--protocol=TCP", "--connect-timeout=5",
         "--host=" + url.hostname, "--port=" + str(url.port),
         "--user=" + unquote(url.username), "--database=" + unquote(url.path[1:]),
         "--execute=SELECT 1"],
        env=env, stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL, timeout=10,
    )
    success = result.returncode == 0
except (EOFError, KeyboardInterrupt, ValueError, OSError, subprocess.TimeoutExpired):
    success = False

print("OK" if success else "FAIL")
sys.exit(0 if success else 1)
'
end
