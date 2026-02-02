# MinerU转换器安装指南

**版本**: v5.0（完全独立封装版）  
**日期**: 2026-02-01

---

## 快速安装（推荐）

### 步骤1：创建符号链接

```bash
# 选项A：创建到用户bin目录（推荐，无需sudo）
mkdir -p ~/bin
ln -s /Users/CS/.claude/skills/mineru-converter/bin/mineru-cli ~/bin/mineru-cli

# 添加到PATH（如果尚未添加）
echo 'export PATH="$PATH:$HOME/bin"' >> ~/.zshrc
source ~/.zshrc
```

```bash
# 选项B：创建到系统目录（需要sudo）
sudo ln -s /Users/CS/.claude/skills/mineru-converter/bin/mineru-cli /usr/local/bin/mineru-cli
```

### 步骤2：验证安装

```bash
# 查看帮助信息
mineru-cli help

# 运行健康检查
mineru-cli healthcheck
```

## 完成后的使用

### Claude自然语言调用（最简单）
```
用户: "处理这个PDF文件"
```

### 命令行调用
```bash
# 转换单个文件
mineru-cli convert file.pdf

# 启用GPU加速
mineru-cli convert file.pdf --gpu --vram 1024

# 批量处理
mineru-cli batch /path/to/pdfs/

# 查看状态
mineru-cli status
```

## 目录结构说明

```
mineru-converter/              ← Skill根目录
├── SKILL.md                   ← Skill定义（Claude识别）
├── README.md                  ← 使用文档
├── INSTALL.md                 ← 本文件
├── bin/
│   └── mineru-cli            ← CLI工具（可执行）
├── lib/                       ← 核心库
│   ├── logger.sh             ← 日志管理
│   ├── validator.sh          ← 文件验证
│   ├── processor.sh          ← 处理逻辑
│   └── cleanup.sh            ← 清理工具
├── env/
│   └── mineru_venv/          ← Python虚拟环境（封装）
├── scripts/                   ← 参考脚本（封装）
│   ├── batch_mineru_safe.sh  ← 方案A++脚本
│   ├── batch_mineru_medium.sh← 方案A+脚本
│   └── batch_mineru_mild.sh  ← 方案B脚本
└── config/
    └── default.conf          ← 默认配置
```

## 卸载方法

### 完全卸载
```bash
# 删除符号链接
rm ~/bin/mineru-cli
# 或
sudo rm /usr/local/bin/mineru-cli

# 删除整个skill目录（包含所有资源）
rm -rf /Users/CS/.claude/skills/mineru-converter
```

## 故障排查

### 问题1：命令找不到
```bash
# 检查符号链接
ls -l ~/bin/mineru-cli
# 或
ls -l /usr/local/bin/mineru-cli

# 检查PATH
echo $PATH | grep mineru
```

### 问题2：健康检查失败
```bash
# 运行详细健康检查
mineru-cli healthcheck

# 检查虚拟环境
ls -la /Users/CS/.claude/skills/mineru-converter/env/mineru_venv/
```

### 问题3：权限错误
```bash
# 重新设置执行权限
chmod +x /Users/CS/.claude/skills/mineru-converter/bin/mineru-cli
chmod +x /Users/CS/.claude/skills/mineru-converter/lib/*.sh
```

## 技术支持

- **完整文档**: [README.md](README.md)
- **Skill定义**: [SKILL.md](SKILL.md)
- **配置文件**: [config/default.conf](config/default.conf)

## 更新日志

### v5.0（2026-02-01）
- ✅ 虚拟环境封装在skill内
- ✅ 参考脚本封装在skill内
- ✅ 零外部依赖
- ✅ 完全独立可分发

---

**安装完成！** 🎉

现在您可以：
1. 直接在终端使用 `mineru-cli` 命令
2. 在Claude中自然语言调用："处理这个PDF文件"
