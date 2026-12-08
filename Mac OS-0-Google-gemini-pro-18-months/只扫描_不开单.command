#!/bin/bash
# 只扫描_不开单.command —— 双击运行：只看有哪些免费试用，不拉起收银台（mac 版）

HERE="$(cd "$(dirname "$0")" && pwd)"
. "$HERE/_common.sh" || exit 1

echo "只扫描，不会拉起收银台。"
echo

PY="$(find_python)" || {
  fatal_no_python
  pause_exit
  exit 1
}
RUNPY="$(ensure_venv "$PY")"

"$RUNPY" pro_trials.py --scan
STATUS=$?

pause_exit
exit "$STATUS"