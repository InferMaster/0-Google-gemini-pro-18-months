#!/bin/bash
# _common.sh —— mac 版公共函数：定位 Python 3.9+、准备 .venv、统一编码、按键暂停。
# 由同目录下的 .command 启动脚本 source，不需要单独运行。

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DIR" || exit 1

# 统一 UTF-8，避免中文输出乱码
export PYTHONIOENCODING=utf-8
export PYTHONUTF8=1
[ -n "${LANG:-}" ] || export LANG=zh_CN.UTF-8

# 之前自检写下的 adb 路径，存在就复用
if [ -f "$DIR/_env.sh" ]; then
  . "$DIR/_env.sh"
fi

_py_ok() {
  # $1 = 解释器路径；要求 3.9+
  "$1" -c 'import sys; sys.exit(0 if sys.version_info >= (3, 9) else 1)' >/dev/null 2>&1
}

find_python() {
  # 依次尝试：$PYTHON → PATH 里的 python3 → Homebrew / 系统 Python
  local cand path
  for cand in "${PYTHON:-}" python3 /opt/homebrew/bin/python3 /usr/local/bin/python3 /usr/bin/python3; do
    [ -n "$cand" ] || continue
    path="$(command -v "$cand" 2>/dev/null)" || continue
    if _py_ok "$path"; then
      printf '%s\n' "$path"
      return 0
    fi
  done
  return 1
}

ensure_venv() {
  # $1 = 基础解释器；在脚本目录下准备 .venv，输出实际要用的解释器
  local base="$1" venv="$DIR/.venv"
  if [ -x "$venv/bin/python" ] && _py_ok "$venv/bin/python"; then
    printf '%s\n' "$venv/bin/python"
    return 0
  fi
  if "$base" -m venv "$venv" >/dev/null 2>&1 && [ -x "$venv/bin/python" ]; then
    printf '%s\n' "$venv/bin/python"
    return 0
  fi
  # 建不出虚拟环境（例如精简版 Python 缺 ensurepip）就直接用系统解释器
  printf '%s\n' "$base"
}

fatal_no_python() {
  echo "[X] 找不到 Python 3.9 或更高版本。"
  echo
  echo "    安装方法（任选其一）："
  echo "      1. 终端执行：xcode-select --install    （命令行工具自带 python3）"
  echo "      2. 打开 https://www.python.org/downloads/macos/ 下载 3.10 以上安装包"
  echo
  echo "    装好后重新双击本脚本。"
}

pause_exit() {
  echo
  printf '按回车键关闭窗口 ...'
  read -r _ || true
  echo
}