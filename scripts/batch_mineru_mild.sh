#!/bin/bash
# MinerU温和并发处理脚本（方案B）
# 特点：2进程并发 + GPU加速(2GB显存)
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
echo "   MinerU温和并发处理（方案B）"
echo "=============================================="
echo "开始时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo "待处理文件: ${#PDF_FILES[@]}个"
echo "并发进程: 2个"
echo "GPU加速: 已启用 (MPS)"
echo "GPU显存: 2GB"
echo "预计耗时: 87-109分钟"
echo "稳定性: ⭐⭐⭐⭐ (需监控温度)"
echo "=============================================="
echo ""

# 如果没有待处理文件，直接退出
if [ ${#PDF_FILES[@]} -eq 0 ]; then
    echo "✅ 所有文件已处理完成！"
    exit 0
fi

# 导出环境变量供子进程使用
export MINERU_ENV="$SCRIPT_DIR/env/mineru_venv/bin/activate"
export OUTPUT_DIR="mineru_final_output"

# 定义处理函数
process_pdf() {
    pdf="$1"
    source "$MINERU_ENV"

    echo "[$(date '+%H:%M:%S')] 🚀 开始处理: $pdf"

    # 执行MinerU转换（温和配置：2GB显存）
    mineru -p "$pdf" \
           -o "$OUTPUT_DIR/" \
           -b pipeline \
           -m auto \
           --device mps \
           --vram 2048

    # 检查处理结果
    if [ $? -eq 0 ]; then
        echo "[$(date '+%H:%M:%S')] ✅ 完成: $pdf"
        return 0
    else
        echo "[$(date '+%H:%M:%S')] ❌ 失败: $pdf"
        return 1
    fi
}

# 导出函数供GNU parallel使用
export -f process_pdf

# 使用GNU parallel进行并发处理（2个进程）
printf '%s\n' "${PDF_FILES[@]}" | \
    parallel -j 2 --line-buffer process_pdf {}

echo ""
echo "=============================================="
echo "   批量处理完成"
echo "结束时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo "=============================================="
