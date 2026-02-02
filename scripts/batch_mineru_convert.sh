#!/bin/bash
# MinerU批量处理脚本
# 生成时间：2026-02-01
# 更新时间: 2026-02-01 (v5.0 - 完全独立封装)

# 获取skill目录并激活内部虚拟环境
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$SCRIPT_DIR/env/mineru_venv/bin/activate"

# 创建输出目录
mkdir -p mineru_final_output

# 开始批量处理
echo "=============================================="
echo "   MinerU批量处理开始"
echo "=============================================="
echo "开始时间：$(date '+%Y-%m-%d %H:%M:%S')"
echo "处理文件数：20个"
echo "=============================================="
echo ""

# 计数器
count=0
total=$(ls -1 *.pdf 2>/dev/null | wc -l | tr -d ' ')

# 批量处理所有PDF
for pdf in *.pdf; do
    if [ -f "$pdf" ]; then
        count=$((count + 1))
        echo ""
        echo "[$count/$total] 正在处理: $pdf"
        echo "开始时间：$(date '+%H:%M:%S')"
        
        # 执行MinerU转换
        mineru -p "$pdf" -o mineru_final_output/ -b pipeline -m auto
        
        if [ $? -eq 0 ]; then
            echo "✅ 完成: $pdf"
        else
            echo "❌ 失败: $pdf"
        fi
        
        echo "结束时间：$(date '+%H:%M:%S')"
        echo "----------------------------------------------"
    fi
done

echo ""
echo "=============================================="
echo "   批量处理完成"
echo "=============================================="
echo "结束时间：$(date '+%Y-%m-%d %H:%M:%S')"
echo "=============================================="
