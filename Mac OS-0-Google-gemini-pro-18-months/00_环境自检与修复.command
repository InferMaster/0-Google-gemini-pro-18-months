#!/bin/bash
# 00_环境自检与修复.command —— 双击运行：检查并修复运行环境（mac 版）

HERE="$(cd "$(dirname "$0")" && pwd)"
. "$HERE/_common.sh" || exit 1

echo "============================================================"
echo "  环境自检与修复（mac）"
echo "============================================================"
echo
echo "  本脚本会依次检查并尝试修复："
echo "    1. Python 版本（需要 3.9+）"
echo "    2. frida 是否安装（缺了自动装 frida==16.5.9）"
echo "    3. adb 在哪（找不到会自动下载 platform-tools）"
echo "    4. 模拟器设备 + 上面登录的 Google 账号"
echo "    5. root 权限"
echo "    6. Play 商店 / Google One / Google Play 服务 是否装好"
echo "    7. 计费模块 module_910.apk 是否存在"
echo
echo "  修复模式已开启（--fix）。首次运行要下载依赖，请耐心等待。"
echo "============================================================"
echo

PY="$(find_python)" || {
  fatal_no_python
  pause_exit
  exit 1
}
RUNPY="$(ensure_venv "$PY")"

echo "  Python: $PY"
if [ "$RUNPY" != "$PY" ]; then
  echo "  虚拟环境: $RUNPY"
fi
echo

"$RUNPY" pro_trials.py --env --fix
STATUS=$?

echo
echo "------------------------------------------------------------"
if [ "$STATUS" -eq 0 ]; then
  echo '  看到 "[OK] 环境自检通过" 后，双击：开通Pro试用叠加.command'
else
  echo "  自检未通过，按上面提示处理后再跑一次本脚本。"
fi
echo "------------------------------------------------------------"
pause_exit
exit "$STATUS"