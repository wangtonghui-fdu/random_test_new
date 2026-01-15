#!/bin/bash

# ==============================================================================
# QXS320C28x 自动化验证平台 - 精简版同步工具 v3.3
# 特性：支持 KEY="VALUE" 格式配置、相对路径、零日志文件
# ==============================================================================

set -e

# --- 0. 路径计算 ---
# 获取脚本所在目录的绝对路径
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
# 获取项目根目录 (假设 script 是项目根目录下的子目录)
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# --- 1. 色彩定义 ---
G='\033[0;32m'
R='\033[0;31m'
B='\033[0;34m'
NC='\033[0m'

# --- 2. 基础配置 ---
LOCAL_FILES=(
    "${PROJECT_ROOT}/remote/random.s"
    "${PROJECT_ROOT}/remote/gr_trace.txt"
    "${PROJECT_ROOT}/remote/random.dat"
)
CONFIG_FILE="${PROJECT_ROOT}/config/ftp.txt"

# --- 3. 辅助函数 ---
msg() { echo -e "${B}[INFO]${NC} $1"; }
ok()  { echo -e "${G}[OK]${NC}   $1"; }
err() { echo -e "${R}[ERR]${NC}  $1"; }

# 读取配置文件
load_config() {
    if [[ ! -f "$CONFIG_FILE" ]]; then
        err "找不到配置文件: $CONFIG_FILE"
        exit 1
    fi

    # 使用 source 直接加载变量 (支持 KEY="VALUE" 格式)
    # 也可以使用 set -a; source "$CONFIG_FILE"; set +a 来导出变量，但这里直接 source 即可
    source "$CONFIG_FILE"

    # 默认端口处理
    if [[ -z "$FTP_PORT" ]]; then 
        FTP_PORT="21"
    fi

    # 校验必要字段
    if [[ -z "$FTP_USER" || -z "$FTP_PASS" || -z "$REMOTE_PATH" || -z "$FTP_SERVER" ]]; then
        err "配置文件 $CONFIG_FILE 缺少必要变量。"
        err "请确保文件中包含以下赋值："
        err 'FTP_USER="...", FTP_PASS="...", REMOTE_PATH="...", FTP_SERVER="..."'
        exit 1
    fi
}

# --- 4. 执行逻辑 ---

# 加载配置
load_config

echo -e "${B}>>> 启动同步至 ${FTP_SERVER} ($REMOTE_PATH)${NC}"

# 环境预检
if ! command -v ftp &>/dev/null; then err "未安装 ftp"; exit 1; fi
# 尝试简单的连接测试
if ! timeout 2 bash -c "</dev/tcp/$FTP_SERVER/$FTP_PORT" 2>/dev/null; then
    err "连接失败: ${FTP_SERVER}:${FTP_PORT}"; exit 1
fi

TOTAL=${#LOCAL_FILES[@]}
IDX=0

for FILE in "${LOCAL_FILES[@]}"; do
    IDX=$((IDX + 1))
    NAME=$(basename "$FILE")

    if [ ! -f "$FILE" ]; then
        err "本地缺失: $NAME (跳过)"; continue
    fi

    echo -ne "${B}[$IDX/$TOTAL]${NC} 正在上传 $NAME ... \r"

    # 执行 FTP (屏蔽输出)
    set +e
    ftp -n -p "$FTP_SERVER" "$FTP_PORT" >/dev/null 2>&1 <<EOF
user "$FTP_USER" "$FTP_PASS"
binary
cd "$REMOTE_PATH"
put "$FILE" "$NAME"
quit
EOF
    STATUS=$?
    set -e

    if [ $STATUS -eq 0 ]; then
        ok "[$IDX/$TOTAL] 完成: $NAME"
    else
        err "[$IDX/$TOTAL] 失败: $NAME (Code: $STATUS)"
    fi
done

# 清理内存中的敏感信息
unset FTP_PASS
echo -e "${B}>>> 同步任务结束${NC}"