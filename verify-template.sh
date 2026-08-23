#!/usr/bin/env bash
# 发布核验：主示例、字体、结构标记和跨页表。

set -euo pipefail

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$SCRIPT_DIR"

allow_font_fallback=${SDUFE_ALLOW_FONT_FALLBACK:-0}
case "$allow_font_fallback" in
  0|1) ;;
  *)
    printf '错误：SDUFE_ALLOW_FONT_FALLBACK 只能设为 0 或 1。\n' >&2
    exit 2
    ;;
esac

log_warning_pattern='undefined|Overfull \\hbox|Underfull \\hbox|Missing character|LaTeX Warning|Package .* Warning'
if [[ "$allow_font_fallback" == 0 ]]; then
  log_warning_pattern+='|Class .* Warning'
else
  printf '提示：兼容字体模式已启用，仅用于无专有字体的 CI 编译检查。\n'
fi

for command_name in xelatex bibtex pdfinfo pdffonts pdftotext rg; do
  command -v "$command_name" >/dev/null 2>&1 || {
    printf '错误：缺少核验命令 %s。\n' "$command_name" >&2
    exit 1
  }
done

./build.sh clean >/dev/null
./build.sh build

if rg -n "$log_warning_pattern" main.log; then
  printf '错误：主示例日志存在警告。\n' >&2
  exit 1
fi

if rg -n 'Warning|Error|error' main.blg; then
  printf '错误：BibTeX 日志存在警告或错误。\n' >&2
  exit 1
fi

pdfinfo main.pdf | rg -q '^Page size:[[:space:]]+595\.28 x 841\.89 pts \(A4\)$'

font_report=$(pdffonts main.pdf)
if awk '
  NR > 2 && $0 !~ /[[:space:]]yes[[:space:]]+yes[[:space:]]+yes[[:space:]]+[0-9]+[[:space:]]+[0-9]+$/ {
    bad = 1
  }
  END { exit bad }
' <<<"$font_report"; then
  :
else
  printf '错误：PDF 存在未嵌入字体。\n' >&2
  exit 1
fi

if [[ "$allow_font_fallback" == 0 ]]; then
  for required_font in SimSun SimHei TimesNewRomanPSMT TimesNewRomanPS-BoldMT; do
    rg -q "$required_font" <<<"$font_report" || {
      printf '错误：PDF 未嵌入 %s。\n' "$required_font" >&2
      exit 1
    }
  done
  if rg -q 'TeXGyreTermes|TeXGyreHeros|DejaVuSansMono' <<<"$font_report"; then
    printf '错误：PDF 仍在使用非规定的西文字体回退。\n' >&2
    exit 1
  fi
else
  rg -q 'TimesNewRoman|TeXGyreTermes' <<<"$font_report" || {
    printf '错误：PDF 缺少可用的西文字体。\n' >&2
    exit 1
  }
  rg -q 'SimSun|SimHei|Noto.*CJK' <<<"$font_report" || {
    printf '错误：PDF 缺少可用的中文字体。\n' >&2
    exit 1
  }
fi

verify_tmp=$(mktemp -d /tmp/sdufe-verify.XXXXXX)
cleanup() {
  rm -rf -- "$verify_tmp"
}
trap cleanup EXIT

pdftotext -layout main.pdf "$verify_tmp/main.txt"
for marker in \
  '学科分类号：79071' \
  '论文编号：370202030001LW' \
  '第1章' \
  '1.1.1研究背景' \
  '（1）理论意义' \
  '①分析框架' \
  '图1-1' \
  '表1-1' \
  '附录A' \
  '攻读学位期间取得的学术成果'; do
  rg -Fq "$marker" "$verify_tmp/main.txt" || {
    printf '错误：主示例缺少结构标记：%s\n' "$marker" >&2
    exit 1
  }
done

cp tests/longtable.tex "$verify_tmp/longtable.tex"
longtable_input=longtable.tex
if [[ "$allow_font_fallback" == 1 ]]; then
  longtable_input='\PassOptionsToClass{fallbackfonts}{sdufethesis}\input{longtable.tex}'
fi
(
  cd "$verify_tmp"
  TEXINPUTS="$SCRIPT_DIR:" xelatex -interaction=nonstopmode -halt-on-error "$longtable_input" >/dev/null
  TEXINPUTS="$SCRIPT_DIR:" xelatex -interaction=nonstopmode -halt-on-error "$longtable_input" >/dev/null
)

if rg -n "$log_warning_pattern" "$verify_tmp/longtable.log"; then
  printf '错误：跨页表测试日志存在警告。\n' >&2
  exit 1
fi

pdftotext -layout "$verify_tmp/longtable.pdf" "$verify_tmp/longtable.txt"
rg -Fq '表1-1 财政收支统计' "$verify_tmp/longtable.txt"
rg -Fq '表1-1 财政收支统计（续表）' "$verify_tmp/longtable.txt"

./build.sh clean >/dev/null
if [[ "$allow_font_fallback" == 0 ]]; then
  printf '发布核验通过：主示例、规定字体、结构编号和跨页表均符合预期。\n'
else
  printf 'CI 核验通过：主示例、兼容字体、结构编号和跨页表均符合预期。\n'
fi
