# 📄 MinerU PDF Converter

<div align="center">

**专业的 PDF 转 Markdown 工具 Claude Skill**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Version](https://img.shields.io/badge/version-5.0.0-green.svg)](https://github.com/CSlawyer1985/mineru-converter-skill)
[![Author](https://img.shields.io/badge/author-陈石(CS)-orange.svg)](https://github.com/CSlawyer1985)
[![Claude](https://img.shields.io/badge/Claude-Skill-purple.svg)](https://claude.ai/)

基于 MinerU 开源项目 | 方案A++策略 | 零外部依赖 | 自动内存管理

[快速开始](#-快速上手) • [核心特性](#-核心特性) • [使用指南](#-典型使用场景) • [FAQ](#-常见问题)

</div>

---

## 📖 项目简介

**MinerU Converter Skill** 是一个专业的 PDF 转 Markdown 工具，基于开源项目 [MinerU (magic-pdf)](https://github.com/opendatalab/MinerU) 开发，专为法律人和知识工作者打造。通过**方案A++策略**实现防死机优化，支持 GPU 加速，提供完全独立封装的 CLI 工具和 Claude Skill，让 PDF 文档转换为 AI 可直接理解和分析的 Markdown 格式。

### 核心价值

💡 **完全独立封装** - 3.4GB 虚拟环境封装在 skill 内，零外部依赖
🚀 **方案A++策略** - 每文件独立进程，自动内存释放，防止死机
⚡ **GPU 加速** - 启用 1GB 显存，速度提升 2-3 倍
🧹 **自动清理** - 临时文件自动删除，保持目录整洁
⚖️ **法律人友好** - Markdown 格式完美支持 AI 法律分析和知识管理

---

## 🎯 为什么法律人需要这个工具？

### PDF vs Markdown 对比

| 特性 | PDF 格式 | Markdown 格式 | 优势 |
|------|----------|---------------|------|
| **AI 可读性** | ❌ 差（需 OCR，容易出错） | ✅ 优秀（纯文本，AI 直接理解） | AI 无缝集成 |
| **搜索检索** | ❌ 困难（二进制格式） | ✅ 简单（毫秒级全文搜索） | 快速定位法条和案例 |
| **文件大小** | ❌ 大（72MB/册） | ✅ 小（1.4MB/册） | 节省 **98%** 空间 |
| **版本控制** | ❌ 二进制（Git 无法 diff） | ✅ 文本（Git 完美支持） | 追踪每次修改 |
| **编辑修改** | ❌ 困难（需专业工具） | ✅ 简单（任何文本编辑器） | 即改即用 |
| **AI 分析** | ❌ 需预处理（OCR+提取） | ✅ 即用（Claude/ChatGPT 直接读取） | 零门槛 AI 分析 |

### 法律工作场景优势

1. **🤖 AI 法律分析**
   - Claude/ChatGPT 可直接读取 MD 文件进行智能分析
   - 自动提取法条、案例、争议焦点
   - 生成要件清单、法律意见书、诉讼策略

2. **📚 知识管理**
   - Obsidian/Logseq 等工具直接导入建立知识图谱
   - 双向链接，自动关联相关法条和案例
   - 构建个人法律知识库

3. **🔍 快速检索**
   - 全文搜索，毫秒级定位关键法条和案例
   - 支持正则表达式，精准匹配
   - 多文件批量搜索，提升研究效率

4. **📝 版本对比**
   - Git 追踪每一次修改
   - 回归历史版本，查看演进过程
   - 对比不同版本的差异

5. **🤝 协作共享**
   - 轻量级文件，便于传输
   - 团队协作，实时同步
   - 跨平台兼容，任何设备都能查看

### 实战案例

**案例 1：上海法院类案办案要件指南（第5-8册）**
- 原始大小：4 个 PDF，共 227MB
- 转换后：4 个 MD，共 5.6MB
- **空间节省：97.5%**
- 处理时间：92 分钟（GPU 加速，平均每册 18 分钟）

**案例 2：最高人民法院理解与适用系列（6 册）**
- 九民纪要：1.6M（原 PDF 约 40MB）
- 新民间借贷解释：1.1M
- 新建设工程施工合同解释（一）：1.0M
- 网络司法拍卖规定：1.1M
- 行政案件案由规定：1.0M
- 强制执行股权规定：632K
- **总处理时间：66 分钟**

---

## ✨ 核心特性

### 🚀 完全独立封装

- **3.4GB 虚拟环境**：封装在 skill 目录内
- **零外部依赖**：不依赖任何外部文件或目录
- **即装即用**：无需配置环境变量，无需安装依赖
- **可移植性**：可直接复制到其他机器使用

### 💡 方案A++策略

**问题背景**：
- 原串行方案：连续处理多个 PDF 会导致内存泄漏、进程僵死
- 处理 20 个文件需要 218 分钟，中途需手动重启
- 临时文件残留，占用磁盘空间

**方案A++优化**：
- ✅ **独立进程**：每个 PDF 文件使用独立进程处理
- ✅ **自动释放**：处理完成后进程自动退出，释放内存
- ✅ **GPU 加速**：启用 1GB 显存，速度提升 2-3 倍
- ✅ **自动清理**：临时文件自动删除，保持目录整洁

### ⚡ GPU 加速

**性能对比**：
| 模式 | 处理速度 | GPU 显存 | 适用场景 |
|------|----------|----------|----------|
| CPU 模式 | 约 50 页/分钟 | 0MB | 低配置电脑 |
| GPU 加速 | 约 150 页/分钟 | 1GB | Apple Silicon / NVIDIA GPU |

**支持平台**：
- Apple Silicon (M1/M2/M3/M4) - MPS 加速
- NVIDIA GPU - CUDA 加速
- Intel/AMD GPU - OpenCL 加速

### 🛡️ 防止死机优化

**性能提升数据**：

| 指标 | 原串行方案 | 方案A++ | 提升 |
|------|-----------|---------|------|
| 处理速度 | 51 页/分钟 | 150 页/分钟 | **3x** |
| 总耗时（20 文件） | 218 分钟 | 70-75 分钟 | **-65%** |
| 内存释放 | 手动重启 | 自动释放 | **∞** |
| 目录整洁度 | 临时文件残留 | 自动清理 | **∞** |
| 稳定性 | ⭐⭐ | ⭐⭐⭐⭐⭐ | **质的飞跃** |

### 🧹 自动清理机制

- 处理成功：自动删除临时工作空间
- 处理失败：保留工作空间供调试，提供清理命令
- 手动清理：`mineru-cli clean --all`
- 定时清理：可配置 cron 任务自动清理

---

## 🏗️ 技术架构

### 目录结构

```
mineru-converter/
├── README.md                      # 本文件（项目说明）
├── SKILL.md                       # Skill 核心定义
├── INSTALL.md                     # 安装指南
│
├── bin/                           # CLI 工具
│   └── mineru-cli                 # 主入口 ⭐
│
├── lib/                           # 核心库
│   ├── processor.sh               # 核心处理逻辑（方案A++）
│   ├── cleanup.sh                 # 清理工具
│   ├── validator.sh               # 文件验证
│   └── logger.sh                  # 日志管理
│
├── env/                           # 虚拟环境（封装）⭐
│   └── mineru_venv/               # Python 虚拟环境（3.4GB）
│       ├── bin/                   # 可执行文件
│       │   ├── mineru             # MinerU 主程序
│       │   ├── python3.13         # Python 解释器
│       │   └── pip                # 包管理器
│       └── lib/python3.13/site-packages/  # 依赖包（70+ 个）
│           ├── mineru            # MinerU 核心包（v2.7.4）
│           ├── magic-pdf         # Magic PDF 处理库
│           ├── torch             # PyTorch（深度学习框架）
│           ├── transformers      # NLP 模型
│           └── ...               # 其他依赖
│
├── scripts/                       # 参考脚本（封装）⭐
│   ├── batch_mineru_safe.sh       # 方案A++（推荐）
│   ├── batch_mineru_medium.sh     # 方案B
│   └── batch_mineru_mild.sh       # 方案C
│
├── config/                        # 配置文件
│   └── default.conf               # 默认配置
│
├── references/                    # 参考资料
│   └── mineru-official-docs.md    # MinerU 官方文档
│
└── tests/                         # 测试文件
```

### CLI 工具架构

```
┌─────────────────────────────────────────┐
│          mineru-cli (CLI 主入口)        │
└──────────────┬──────────────────────────┘
               ↓
┌─────────────────────────────────────────┐
│     核心库 (lib/*.sh)                   │
│  - processor.sh: 处理逻辑               │
│  - cleanup.sh: 清理工具                 │
│  - validator.sh: 文件验证               │
│  - logger.sh: 日志管理                  │
└──────────────┬──────────────────────────┘
               ↓
┌─────────────────────────────────────────┐
│  虚拟环境 (env/mineru_venv/)             │
│  - mineru: PDF 转 Markdown 引擎         │
│  - torch: 深度学习框架                  │
│  - transformers: NLP 模型               │
└─────────────────────────────────────────┘
```

---

## ⚙️ 系统要求

### 最低配置

- **CPU**: 4 核心及以上
- **内存**: 8GB 及以上（推荐 16GB）
- **硬盘**: 至少 4GB 可用空间
- **操作系统**: macOS / Linux
- **Python**: 3.13（已封装，无需安装）

### 推荐配置

- **CPU**: 8 核心及以上
- **内存**: 32GB 及以上
- **GPU**: Apple Silicon (M1/M2/M3/M4) 或 NVIDIA GPU（支持 CUDA）
- **GPU 显存**: 1GB 及以上
- **硬盘**: SSD（推荐）

### 性能对比

| 配置 | 处理速度 | 适用场景 |
|------|----------|----------|
| 低配置（4核CPU + 8GB内存） | 约 50 页/分钟 | 偶尔使用 |
| 中配置（8核CPU + 16GB内存） | 约 100 页/分钟 | 日常使用 |
| 高配置（GPU加速） | 约 150 页/分钟 | 批量处理 |

---

## 🚀 快速上手

### 安装

#### 方式 1：直接复制（推荐）

```bash
# 1. 克隆仓库
git clone https://github.com/CSlawyer1985/mineru-converter-skill.git

# 2. 复制到 Claude Code skills 目录
cp -r mineru-converter ~/.claude/skills/

# 3. 验证安装
~/.claude/skills/mineru-converter/bin/mineru-cli --version
```

#### 方式 2：创建符号链接（可选）

```bash
# 创建符号链接到 PATH（推荐）
ln -s ~/.claude/skills/mineru-converter/bin/mineru-cli \
      /usr/local/bin/mineru-cli

# 验证安装
mineru-cli --version
```

### 使用方式 1：Claude 自然语言调用（最简单）

```
用户: "处理这个PDF文件"
Claude: [自动调用 mineru-cli，处理完成后清理临时文件]
```

**示例**：

```
请将以下PDF文件转换为Markdown格式：

/Users/CS/文档/上海法院类案办案要件指南（第5册）.pdf

要求：
1. 输出到PDF所在目录
2. 启用GPU加速
3. 自动清理临时文件
```

### 使用方式 2：命令行调用

#### 转换单个文件

```bash
# 基本用法（输出到PDF所在目录）
mineru-cli convert file.pdf

# 指定输出目录
mineru-cli convert file.pdf -o /path/to/output/

# 启用GPU加速（推荐）
mineru-cli convert file.pdf --gpu --vram 1024

# 详细日志
mineru-cli convert file.pdf --verbose
```

#### 批量处理

```bash
# 处理整个目录
mineru-cli batch /path/to/pdfs/

# 跳过已完成的文件（断点续传）
mineru-cli batch /path/to/pdfs/ --resume

# 指定输出目录
mineru-cli batch /path/to/pdfs/ -o /path/to/output/
```

#### 查看状态

```bash
# 查看处理进度
mineru-cli status

# 查看系统资源
mineru-cli status --resources
```

#### 清理临时文件

```bash
# 清理所有临时文件
mineru-cli clean --all

# 清理指定工作空间
mineru-cli clean --workspace 20260201_143022

# 只清理日志
mineru-cli clean --logs-only
```

#### 健康检查

```bash
# 一键健康检查
mineru-cli healthcheck
```

输出示例：
```
=== MinerU工具健康检查 ===
1️⃣ 虚拟环境: ✅ 存在
2️⃣ CLI工具: ✅ 已安装
3️⃣ 临时目录: ✅ 干净
4️⃣ 系统资源:
   - 可用内存: 18GB
   - CPU使用率: 12%
5️⃣ 运行进程: ✅ 无（已清理）
=== 检查完成 ===
```

---

## 📊 性能数据

### 处理速度对比

| 文件类型 | 页数 | CPU 模式 | GPU 加速 | 提升 |
|---------|------|----------|---------|------|
| 类案指南第5册 | ~400页 | 36分钟 | 18分钟 | 2x |
| 类案指南第6册 | ~200页 | 18分钟 | 9分钟 | 2x |
| 九民纪要 | ~600页 | 54分钟 | 27分钟 | 2x |
| 网络司法拍卖规定 | ~300页 | 27分钟 | 12分钟 | 2.25x |

### 内存使用情况

| 阶段 | 内存占用 | 说明 |
|------|----------|------|
| 空闲 | ~200MB | 虚拟环境基础内存 |
| 处理中（CPU） | 8-10GB | 加载模型和处理数据 |
| 处理中（GPU） | 6-8GB | GPU 分担部分计算 |
| 处理完成 | ~200MB | 自动释放，回到空闲 |

### 文件大小对比

| 文档 | PDF 大小 | MD 大小 | 压缩率 |
|------|----------|---------|--------|
| 类案指南第5册 | 72MB | 1.4MB | 98.1% |
| 类案指南第6册 | 32MB | 951KB | 97.0% |
| 九民纪要 | ~40MB | 1.6MB | 96.0% |
| **平均** | - | - | **97.5%** |

---

## 💼 典型使用场景

### 场景 1：律师批量转换案卷材料

**场景描述**：律师需要将多年积累的案卷材料（PDF格式）转换为 Markdown，便于 AI 分析和知识管理。

**使用方法**：

```bash
# 批量处理整个目录
mineru-cli batch /path/to/案卷材料/ --resume --gpu
```

**优势**：
- ✅ 自动跳过已转换的文件（断点续传）
- ✅ GPU 加速，处理速度快（3倍提升）
- ✅ 自动清理临时文件，不占用磁盘空间
- ✅ Markdown 格式便于导入 Obsidian 建立知识图谱

---

### 场景 2：法学院教师准备教学材料

**场景描述**：教师需要将法律法规、司法解释等 PDF 文档转换为 Markdown，便于学生阅读和检索。

**使用方法**：

```bash
# 转换单个文件
mineru-cli convert 最高人民法院关于审理民间借贷案件适用法律若干问题的规定.pdf --gpu

# 指定输出到教学材料目录
mineru-cli convert *.pdf -o ~/教学材料/民法典/ --gpu
```

**优势**：
- ✅ 保留原 PDF 的格式和结构
- ✅ Markdown 格式支持全文搜索
- ✅ 学生可在任何设备上查看（无需 PDF 阅读器）
- ✅ 便于添加注释和批注

---

### 场景 3：企业法务合规知识库建设

**场景描述**：企业法务需要建立法律法规知识库，将大量 PDF 文档转换为 Markdown，便于团队协作和知识共享。

**使用方法**：

```bash
# 批量处理并输出到团队共享目录
mineru-cli batch /公司法规/ -o /团队共享/法规知识库/ --gpu --resume
```

**优势**：
- ✅ 文件大小减少 98%，节省存储空间
- ✅ Git 版本控制，追踪每次修改
- ✅ 团队协作，实时同步
- ✅ AI 驱动的智能检索和分析

---

### 场景 4：研究人员文献整理

**场景描述**：研究人员需要将学术论文、法律文献等 PDF 文档转换为 Markdown，便于文献管理和引用。

**使用方法**：

```bash
# 转换单篇论文
mineru-cli convert 论文.pdf -o ~/文献库/ --gpu

# 批量转换整个文件夹
mineru-cli batch ~/下载的论文/ -o ~/文献库/ --resume --gpu
```

**优势**：
- ✅ 提取文本和表格，保留格式
- ✅ 支持引用管理工具（Zotero、EndNote）
- ✅ 便于添加注释和高亮
- ✅ 跨平台兼容

---

## 🛠️ 进阶使用技巧

### 技巧 1：断点续传

```bash
# 使用 --resume 参数自动跳过已完成的文件
mineru-cli batch /path/to/pdfs/ --resume --gpu
```

### 技巧 2：自定义输出目录

```bash
# 将不同类型的PDF输出到不同目录
mineru-cli convert 民法典.pdf -o ~/法规库/民法/
mineru-cli convert 刑法典.pdf -o ~/法规库/刑法/
mineru-cli convert 行政法.pdf -o ~/法规库/行政法/
```

### 技巧 3：定时批量处理

```bash
# 使用 cron 定时任务批量处理新增PDF
# 编辑 crontab
crontab -e

# 添加定时任务（每天凌晨2点处理）
0 2 * * * ~/.claude/skills/mineru-converter/bin/mineru-cli batch ~/下载的PDF/ --gpu >> ~/mineru.log 2>&1
```

### 技巧 4：性能调优

```bash
# GPU 显存不足时降低显存占用
mineru-cli convert file.pdf --gpu --vram 512

# CPU 模式（适用于无GPU环境）
mineru-cli convert file.pdf --no-gpu

# 增加重试次数（网络不稳定时）
mineru-cli convert file.pdf --retry 5
```

### 技巧 5：日志管理

```bash
# 启用详细日志
mineru-cli convert file.pdf --verbose

# 查看处理日志
mineru-cli status

# 清理日志
mineru-cli clean --logs-only
```

---

## 📁 项目结构

```
mineru-converter/
├── README.md                      # 本文件（项目说明）
├── SKILL.md                       # Skill 核心定义
├── INSTALL.md                     # 安装指南
│
├── bin/                           # CLI 工具
│   └── mineru-cli                 # 主入口 ⭐
│
├── lib/                           # 核心库
│   ├── processor.sh               # 核心处理逻辑（方案A++）
│   ├── cleanup.sh                 # 清理工具
│   ├── validator.sh               # 文件验证
│   └── logger.sh                  # 日志管理
│
├── env/                           # 虚拟环境（封装）⭐
│   └── mineru_venv/               # Python 虚拟环境（3.4GB）
│       ├── bin/                   # 可执行文件
│       │   ├── mineru             # MinerU 主程序
│       │   ├── mineru-api         # API 服务器
│       │   ├── mineru-gradio      # Web UI
│       │   ├── python3.13         # Python 解释器
│       │   └── pip                # 包管理器
│       └── lib/python3.13/site-packages/  # 依赖包（70+ 个）
│
├── scripts/                       # 参考脚本（封装）⭐
│   ├── batch_mineru_safe.sh       # 方案A++（推荐）
│   ├── batch_mineru_medium.sh     # 方案B
│   └── batch_mineru_mild.sh       # 方案C
│
├── config/                        # 配置文件
│   └── default.conf               # 默认配置
│
├── references/                    # 参考资料
│   └── mineru-official-docs.md    # MinerU 官方文档
│
└── tests/                         # 测试文件
```

---

## ❓ 常见问题

### Q1：这个 Skill 适合哪些人群使用？

**A**：
- 👨‍💼 **律师/法律顾问**：转换案卷材料，便于 AI 分析和知识管理
- 🎓 **法学教师/学生**：转换法律法规和司法解释，便于教学和学习
- 🏢 **企业法务**：建立合规知识库，团队协作和知识共享
- 📚 **研究人员**：转换学术论文和法律文献，便于文献管理和引用
- 📖 **知识管理者**：使用 Obsidian/Logseq 等工具建立个人知识库

### Q2：GPU 加速有什么优势？

**A**：
- ⚡ **速度提升**：处理速度提升 2-3 倍（150页/分钟 vs 50页/分钟）
- 💡 **效率提升**：批量处理大量文件时节省大量时间
- 🛡️ **稳定性**：GPU 分担计算压力，降低 CPU 占用

**注意事项**：
- 需要 Apple Silicon (M1/M2/M3/M4) 或 NVIDIA GPU
- GPU 显存建议 1GB 及以上
- 可通过 `--vram` 参数调整显存占用

### Q3：如何处理大量 PDF 文件？

**A**：
```bash
# 使用 batch 命令批量处理
mineru-cli batch /path/to/pdfs/ --resume --gpu

# 使用 --resume 参数支持断点续传
# 自动跳过已完成的文件
```

**优势**：
- ✅ 自动跳过已完成的文件
- ✅ 处理失败自动重试（默认3次）
- ✅ 独立进程，一个失败不影响其他文件

### Q4：转换后的 Markdown 文件质量如何？

**A**：
- ✅ 保留原 PDF 的格式和结构
- ✅ 提取文本和表格
- ✅ OCR 识别扫描版 PDF（质量 A/B 级）
- ✅ 支持中英文混合文档

**注意事项**：
- ⚠️ 复杂表格可能需要手动调整
- ⚠️ 图片会转换为链接，需要单独保存
- ⚠️ 扫描版 PDF 依赖 OCR 质量

### Q5：如何参与贡献？

**A**：欢迎贡献！请查看 [贡献指南](#-贡献指南)部分。

### Q6：有技术支持吗？

**A**：
- 📧 Email：chenshi@hightac.com
- 💬 GitHub Issues：[提交问题](https://github.com/CSlawyer1985/mineru-converter-skill/issues)
- 📖 文档：[查看完整文档](./SKILL.md)

---

## 🤝 贡献指南

欢迎任何形式的贡献！

### 贡献方式

1. **报告 Bug**：在 GitHub Issues 中提交问题
2. **提出建议**：在 GitHub Discussions 中讨论新功能
3. **提交代码**：Fork 仓库，创建分支，提交 Pull Request
4. **完善文档**：改进文档内容，修正错误
5. **分享经验**：分享使用经验和技巧

### 开发指南

```bash
# 1. Fork 仓库
# 2. 克隆你的 Fork
git clone https://github.com/你的用户名/mineru-converter-skill.git

# 3. 创建分支
git checkout -b feature/你的功能名

# 4. 提交更改
git add .
git commit -m "Add: 你的功能描述"

# 5. 推送到你的 Fork
git push origin feature/你的功能名

# 6. 创建 Pull Request
```

### 代码规范

- 使用 Bash 脚本格式
- 遵循现有的代码结构
- 提供清晰的 Commit Message
- 包必要的示例和说明

---

## 🙏 致谢

本 Skill 基于开源项目 [MinerU (magic-pdf)](https://github.com/opendatalab/MinerU) 开发，感谢 MinerU 原团队的卓越贡献。

**特别感谢**：
- **MinerU 团队**：开发了优秀的 PDF 转 Markdown 引擎
- **magic-pdf 项目**：提供了强大的 PDF 处理能力
- **PyTorch 团队**：提供了深度学习框架
- **Hugging Face**：提供了 NLP 预训练模型

同时感谢 Claude Code 团队提供的优秀 AI 平台。

---

## 📜 许可说明

### 使用许可

本 Skill 基于 MIT 开源协议，供法律实务工作者和 AI 系统使用。

**允许**：
- ✅ 自由使用和学习
- ✅ 在法律实务中应用
- ✅ 基于此 Skill 进行改进和优化
- ✅ 分享和传播（请保留作者信息和数据来源）

### 开源协议

- **本 Skill**：MIT License
- **MinerU**：遵循 MinerU 的开源协议（Apache 2.0）
- **其他依赖**：遵循各自的开源协议

### 免责声明

- ⚠️ 本工具转换结果仅供参考
- ⚠️ 转换质量取决于原始 PDF 质量
- ⚠️ 扫描版 PDF 依赖 OCR 质量
- ⚠️ 作者不对转换结果产生的后果承担责任

---

## 👨‍💻 作者信息

<div align="center">

### 陈石（CS）

**浙江海泰律师事务所 高级合伙人**

[![GitHub](https://img.shields.io/badge/GitHub-CSlawyer1985-blue.svg)](https://github.com/CSlawyer1985)
[![Email](https://img.shields.io/badge/Email-chenshi@hightac.com-green.svg)](mailto:chenshi@hightac.com)

</div>

#### 职业身份

- 🏢 **浙江海泰律师事务所高级合伙人**
- ⚖️ **专业领域**：建筑房地产、公司法、投融资及商事争议解决
- 🎓 **执业年限**：15+ 年

#### 学术背景

- 📚 **著作**：《赋能法律人：AI 底层思维与应用范式》（2025年12月出版）
- 🎯 **研究方向**：AI 与法律的深度融合应用
- 🏛️ **实务经验**：承办大量民商事案件、建设工程纠纷、公司股权纠纷等

#### 技术专长

- 🤖 **AI + 法律**：AI 与法律的深度融合探索
- 🔧 **Prompt Engineering**：设计结构化、高精度的 Prompt 完成复杂法律任务
- 🧠 **跨学科思维**：结合哲学、控制论、社会进化论等进行深度思考
- 💻 **技术栈**：熟悉 Python、Claude AI、Ollama 等 AI 工具
- 🎓 **讲座培训**：在包头等地举办 AI 与法律应用主题讲座

#### 主要成果

- ⭐ **China Lawyer Analyst Skill**：专业的中国法律分析 Claude Skill（v3.3）
- ⭐ **MinerU Converter Skill**：专业的 PDF 转 Markdown 工具（v5.0）
- ⭐ **著作出版**：《赋能法律人：AI 底层思维与应用范式》
- ⭐ **讲座分享**：AI 与法律深度融合应用、Prompt Engineering 等

#### 联系方式

- 📧 **Email**：chenshi@hightac.com
- 🏢 **地址**：浙江海泰律师事务所
- 🔗 **GitHub**：[CSlawyer1985](https://github.com/CSlawyer1985)
- 📚 **著作**：《赋能法律人：AI 底层思维与应用范式》

---

## 📦 版本历史

### v5.0（当前版本）- 2026年2月1日

**核心特性**：
- ✅ 虚拟环境封装在 skill 内（env/mineru_venv/，3.4GB）
- ✅ 参考脚本封装在 skill 内（scripts/*.sh）
- ✅ 零外部依赖，完全独立可分发
- ✅ 用户工作目录保持简洁（只有 PDF + MD）
- ✅ CLI 工具集成（bin/mineru-cli）

**方案A++优化**：
- ✅ 每文件独立进程，自动内存释放
- ✅ GPU 加速，速度提升 2-3 倍
- ✅ 自动清理临时文件
- ✅ 防止死机，稳定性提升

### v4.0（已废弃）

- ❌ 虚拟环境在外部目录
- ❌ 参考脚本分散存放
- ❌ 用户目录杂乱

### v1.0 - v3.0（历史版本）

详见 GitHub Releases。

---

## 🗺️ 路线图

### v5.1（计划中）- 2026年Q2

- ⏳ 增加更多输出格式（HTML、EPUB）
- ⏳ 支持批量转换进度条
- ⏳ 支持自定义 OCR 参数
- ⏳ 优化表格提取质量

### v6.0（未来规划）- 2026年Q3-Q4

- 🔮 支持 Windows 系统
- 🔮 Web UI 界面
- 🔮 云端处理服务
- 🔮 API 接口

### v7.0（长期愿景）- 2027年

- 🔮 开源社区共建
- 🔮 专业版（收费版本，更多功能）
- 🔮 浏览器插件
- 🔮 移动端支持

---

## 🌟 Star History

如果这个项目对你有帮助，请给它一个 ⭐️ Star！

[![Star History Chart](https://api.star-history.com/svg?repos=CSlawyer1985/mineru-converter-skill&type=Date)](https://star-history.com/#CSlawyer1985/mineru-converter-skill&Date)

---

<div align="center">

**Made with ❤️ by [陈石（CS）](https://github.com/CSlawyer1985)**

**基于开源项目 [MinerU (magic-pdf)](https://github.com/opendatalab/MinerU)**

**[⬆ 返回顶部](#-mineru-pdf-converter)**

</div>