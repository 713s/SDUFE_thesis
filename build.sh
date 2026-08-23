#!/usr/bin/env bash
# 山东财经大学博士学位论文模板构建脚本
# 用法：./build.sh build | clean | all

set -euo pipefail

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$SCRIPT_DIR"

allow_font_fallback=${SDUFE_ALLOW_FONT_FALLBACK:-0}
case "$allow_font_fallback" in
  0) main_input=main.tex ;;
  1) main_input='\PassOptionsToClass{fallbackfonts}{sdufethesis}\input{main.tex}' ;;
  *)
    printf '错误：SDUFE_ALLOW_FONT_FALLBACK 只能设为 0 或 1。\n' >&2
    exit 2
    ;;
esac

require_command() {
  command -v "$1" >/dev/null 2>&1 || {
    printf '错误：未找到 %s，请安装 TeX Live 并确保它在 PATH 中。\n' "$1" >&2
    exit 1
  }
}

run() {
  printf '\n>>> %s\n' "$*"
  "$@"
}

build_pdf() {
  require_command xelatex
  require_command bibtex
  run xelatex -interaction=nonstopmode -halt-on-error "$main_input"
  run bibtex main
  run xelatex -interaction=nonstopmode -halt-on-error "$main_input"
  run xelatex -interaction=nonstopmode -halt-on-error "$main_input"
  test -s main.pdf
  printf '\n编译完成：%s/main.pdf\n' "$SCRIPT_DIR"
}

clean_files() {
  find . -maxdepth 1 -type f \( \
    -name '*.aux' -o -name '*.bbl' -o -name '*.blg' -o -name '*.log' \
    -o -name '*.out' -o -name '*.toc' -o -name '*.lof' -o -name '*.lot' \
    -o -name '*.xdv' -o -name '*.bcf' -o -name '*.run.xml' -o -name '*.fls' \
    -o -name '*.fdb_latexmk' -o -name '*.synctex.gz' \
  \) -delete
  find contents -maxdepth 1 -type f -name '*.aux' -delete
  find figures -maxdepth 1 -type f -name 'make_logo.*' -delete
  printf '中间文件已清理；源文件和 main.pdf 保留。\n'
}

case "${1:-}" in
  build) build_pdf ;;
  clean) clean_files ;;
  all) build_pdf; clean_files ;;
  *)
    printf '用法：%s {build|clean|all}\n' "$0" >&2
    exit 2
    ;;
esac
