#!/bin/bash
# MinerU安全处理脚本（防止内存泄漏）
# 核心优化：每处理完一个文件后完全退出进程，强制释放内存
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
echo "   MinerU安全处理模式（防内存泄漏）"
echo "=============================================="
echo "开始时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo "待处理文件: ${#PDF_FILES[@]}个"
echo "处理模式: 单文件独立进程"
echo "内存优化: 每文件后强制释放"
echo "GPU加速: 已启用 (MPS, 1GB)"
echo "预计耗时: 120-150分钟（包含进程重启时间）"
echo "稳定性: ⭐⭐⭐⭐⭐（最高）"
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

# 逐个处理文件（每个文件都是独立进程）
for pdf in "${PDF_FILES[@]}"; do
    count=$((count + 1))

    echo ""
    echo "[$count/$total] 🚀 开始处理: $pdf"
    echo "开始时间: $(date '+%H:%M:%S')"

    # 为每个文件启动独立的mineru进程
    # 进程结束后自动释放所有内存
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

    # 强制垃圾回收（如果有Python进程残留）
    sync
    # macOS不需要手动drop caches，系统会自动管理

    # 短暂等待，确保系统稳定
    sleep 2
done

echo ""
echo "=============================================="
echo "   批量处理完成"
echo "结束时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo "总计: $total 个文件"
echo "成功: $success_count 个"
echo "失败: $failed_count 个"
echo "=============================================="
