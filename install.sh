#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source_dir="$repo_dir/skills"
target_dir="$HOME/.agents/skills"

list_skills() {
    local skill
    for skill in "$source_dir"/*/SKILL.md; do
        [[ -f "$skill" ]] || continue
        basename "$(dirname "$skill")"
    done
}

case "${1:-}" in
    --help|-h)
        printf '用法：bash install.sh [--list | 技能名称 ...]\n不指定名称时安装全部自定义技能，已有技能不会被覆盖。\n安装目录：%s\n' "$target_dir"
        exit 0
        ;;
    --list)
        list_skills
        exit 0
        ;;
esac

if [[ $# -eq 0 ]]; then
    mapfile -t names < <(list_skills)
else
    names=("$@")
fi
# 先验证所有名称，再执行安装。
for name in "${names[@]}"; do
    if [[ ! "$name" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] || [[ ! -f "$source_dir/$name/SKILL.md" ]]; then
        printf '未知技能：%s\n' "$name" >&2
        exit 1
    fi
done
mkdir -p -- "$target_dir"
for name in "${names[@]}"; do
    dest="$target_dir/$name"
    if [[ -e "$dest" || -L "$dest" ]]; then
        printf '跳过已存在的技能：%s（不会覆盖）\n' "$name"
        continue
    fi
    mkdir -- "$dest"
    cp -R -- "$source_dir/$name/." "$dest/"
    printf '已安装：%s\n' "$dest"
done
