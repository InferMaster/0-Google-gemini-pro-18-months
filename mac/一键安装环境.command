#!/bin/bash
# 一键安装环境.command —— 纯环境安装（setup_env.py 的入口）
# 用法：直接双击 = 安装；终端里执行 "一键安装环境.command check" = 只自检不安装

HERE="$(cd "$(dirname "$0")" && pwd)"
. "$HERE/_common.sh" || exit 1

echo "============================================================"
echo "  Google AI Pro · 一键安装环境（mac）"
echo "============================================================"
echo "  [1] 检查 Python"
echo "  [2] 安装 frida 16.5.9"
echo "  [3] 查找 adb（Homebrew / Android SDK / 自动下载）"
echo "  [4] 连接模拟器"
echo "  [5] 环境自检"
echo "============================================================"
echo

PY="$(find_python)" || {
  fatal_no_python
  pause_exit
  exit 1
}
RUNPY="$(ensure_venv "$PY")"
echo "[1/5] Python: $PY"
"$PY" --version
echo

if [ "${1:-}" = "check" ]; then
  echo "[check 模式] 只做自检，不安装"
  echo
  "$RUNPY" pro_trials.py --env
  STATUS=$?
  echo
  pause_exit
  exit "$STATUS"
fi

echo "[2/5] 开始安装。首次运行要下载 frida，可能需要 1–2 分钟。"
echo
"$RUNPY" setup_env.py
STATUS=$?

echo
echo "============================================================"
if [ "$STATUS" -eq 0 ]; then
  echo "  环境就绪"
  echo "============================================================"
  echo "  下一步：双击「00_环境自检与修复.command」确认全绿，"
  echo "  再双击「开通Pro试用叠加.command」开始。"
  echo
  echo "  只想重跑一次自检："
  echo "    ./一键安装环境.command check"
else
  echo "  安装失败"
  echo "============================================================"
  echo "  常见原因："
  echo "    1. 模拟器没开 ROOT          —— 在模拟器设置里打开 root 后重启"
  echo "    2. 模拟器没开 ADB 调试      —— 在模拟器设置里允许本地连接"
  echo "    3. 模拟器没启动 / 端口不对  —— 先启动模拟器，或用 --serial 指定"
  echo "    4. 网络挡住了 frida 下载    —— 换网络或挂代理后重试"
  echo "    5. Play 商店 / Google One 缺失 —— 在模拟器里装好并登录账号"
fi
echo "============================================================"
pause_exit
exit "$STATUS"