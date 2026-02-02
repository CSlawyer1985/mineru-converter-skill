#!/bin/bash
# MinerU中间方案处理脚本（方案A+）
# 特点：单进程处理 + GPU加速(1GB显存)
# 优势：GPU加速但无并发，稳定性高
# 创建时间: 2026-02-01
# 更新时间: 2026-02-01 (v5.0 - 完全独立封装)

# 获取skill目录并激活内部虚拟环境
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$SCRIPT_DIR/env/mineru_venv/bin/activate"

# 创建输出目录
mkdir -p mineru_final_output

# 收集待处理文件（自动跳过已完成的）
PDF_FILES=()
for pdf in *.pdf; do
    if [ -f "$pdf" ]; then
        output_dir="mineru_final_output/${pdf%.pdf}"
        if [ ! -d "$output_dir" ]; then
            PDF_FILES+=("$pdf")
        fi
    fi
done

# 显示处理信息
echo "=============================================="
echo "   MinerU中间方案处理（方案A+）"
echo "=============================================="
echo "开始时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo "待处理文件: ${#PDF_FILES[@]}个"
echo "并发进程: 1个（单进程，无并发）"
echo "GPU加速: 已启用 (MPS)"
echo "GPU显存: 1GB（最低配置）"
echo "预计耗时: 99-121分钟"
echo "稳定性: ⭐⭐⭐⭐⭐（无资源竞争）"
echo "=============================================="
echo ""

# 如果没有待处理文件，直接退出
if [ ${#PDF_FILES[@]} -eq 0 ]; then
    echo "✅ 所有文件已处理完成！"
    exit 0
fi

# 计数器
count=0
total=${#PDF_FILES[@]}
success_count=0
failed_count=0

# 逐个处理文件（单进程）
for pdf in "${PDF_FILES[@]}"; do
    count=$((count + 1))

    echo "[$count/$total] 🚀 开始处理: $pdf"
    echo "开始时间: $(date '+%H:%M:%S')"

    # 执行MinerU转换（中间方案：单进程 + 1GB GPU）
    mineru -p "$pdf" \
           -o mineru_final_output/ \
           -b pipeline \
           -m auto \
           --device mps \
           --vram 1024

    # 检查处理结果
    if [ $? -eq 0 ]; then
        echo "[$(date '+%H:%M:%S')] ✅ 完成: $pdf"
        success_count=$((success_count + 1))
    else
        echo "[$(date '+%H:%M:%S')] ❌ 失败: $pdf"
        failed_count=$((failed_count + 1))
    fi

    echo "----------------------------------------------"
    echo ""
done

echo ""
echo "=============================================="
echo "   批量处理完成"
echo "结束时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo "总计: $total 个文件"
echo "成功: $success_count 个"
echo "失败: $failed_count 个"
echo "=============================================="
