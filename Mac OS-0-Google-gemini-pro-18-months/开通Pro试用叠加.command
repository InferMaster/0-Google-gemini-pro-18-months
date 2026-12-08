#!/bin/bash
# 开通Pro试用叠加.command —— 双击运行主程序：自检 + 扫描 + 拉起收银台（mac 版）

HERE="$(cd "$(dirname "$0")" && pwd)"
. "$HERE/_common.sh" || exit 1

echo "============================================================"
echo "  Google AI Pro 免费试用叠加（mac）"
echo "============================================================"
echo
echo "  今天扣款：US$0.00"
echo "  收银台里的【订阅】需要你手动点两次。"
echo '  等待「正在处理」的这 15 秒不要断网。'
echo "============================================================"
echo

PY="$(find_python)" || {
  fatal_no_python
  pause_exit
  exit 1
}
RUNPY="$(ensure_venv "$PY")"

"$RUNPY" pro_trials.py
STATUS=$?

pause_exit
exit "$STATUS"