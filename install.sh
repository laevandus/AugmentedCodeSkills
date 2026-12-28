#!/usr/bin/env bash
set -eu

usage() {
    echo 'Usage: ./install.sh [--codex] [--claude] [--skill orchestrate|review-ios] [--status|--uninstall] [--help]'
}

root=$(cd -P -- "$(dirname -- "$0")" && pwd -P)
: "${HOME:?HOME required}"
[[ $HOME == /* && $HOME != / ]] || exit 2
codex=false
claude=false
mode=install
skill=''
while (($#)); do
    case $1 in
        --help) usage; exit 0 ;;
        --codex) codex=true ;;
        --claude) claude=true ;;
        --status|--uninstall)
            [[ $mode == install ]] || { usage; exit 2; }
            mode=${1#--} ;;
        --skill)
            [[ -z $skill ]] || exit 2
            shift
            case ${1-} in
                orchestrate|review-ios) skill=$1 ;;
                *) usage; exit 2 ;;
            esac ;;
        *) usage; exit 2 ;;
    esac
    shift
done

if ! $codex && ! $claude; then
    codex=true
    claude=true
fi
result=0
for runtime in .agents .claude; do
    if [[ $runtime == .agents ]]; then
        $codex || continue
    else
        $claude || continue
    fi
    dir="$HOME/$runtime/skills"
    for name in orchestrate review-ios; do
        [[ -z $skill || $skill == "$name" ]] || continue
        target="$root/skills/$name"
        link="$dir/$name"
        state=absent
        if [[ -L $link || -e $link ]]; then
            if [[ -L $link && $(readlink "$link" && echo end) == "$target"$'\n'end ]]; then
                state=linked
                if [[ $mode == uninstall ]]; then
                    unlink "$link"
                    state=removed
                elif [[ ! -f $target/SKILL.md ]]; then
                    state=broken
                    result=1
                fi
            else
                state=conflict
                result=1
            fi
        elif [[ $mode == install ]]; then
            [[ -f $target/SKILL.md ]] || exit 1
            mkdir -p "$dir"
            ln -s "$target" "$link"
            state=installed
        fi
        echo "$state  $link"
    done
done
exit "$result"
