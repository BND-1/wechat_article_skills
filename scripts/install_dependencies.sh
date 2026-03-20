#!/bin/bash
# wechat-tech-writer 技能依赖安装脚本
# 用于读取 Word/PDF 文档并生成技术文章

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "📦 正在安装 wechat-tech-writer 技能依赖..."

# 检查并安装 Homebrew 依赖
install_brew_package() {
    local pkg=$1
    if ! brew list "$pkg" &>/dev/null; then
        echo "  ➜ 安装 $pkg..."
        brew install "$pkg"
    else
        echo "  ✅ $pkg 已安装"
    fi
}

# 安装 pandoc (Word 文档读取)
install_brew_package "pandoc"

# 安装 poppler (PDF 文本提取，包含 pdftotext)
install_brew_package "poppler"

# 安装 python-docx (备选方案，用于复杂 Word 文档)
if ! python3 -c "import docx" 2>/dev/null; then
    echo "  ➜ 安装 python-docx..."
    pip3 install python-docx
else
    echo "  ✅ python-docx 已安装"
fi

# 安装 pdfplumber (备选方案，用于保留 PDF 结构)
if ! python3 -c "import pdfplumber" 2>/dev/null; then
    echo "  ➜ 安装 pdfplumber..."
    pip3 install pdfplumber
else
    echo "  ✅ pdfplumber 已安装"
fi

echo ""
echo "✅ 所有依赖安装完成！"
echo ""
echo "可用功能："
echo "  - pandoc: 读取 .docx Word 文档"
echo "  - pdftotext: 读取 .pdf PDF 文档"
echo "  - python-docx: 复杂 Word 文档备选方案"
echo "  - pdfplumber: PDF 结构保留备选方案"
