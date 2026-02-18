#!/bin/bash
# 拆分PDF为多个部分

INPUT="/workspace/projects/hobo-catalog.pdf"
OUTPUT_DIR="/workspace/projects/public/catalog"

echo "开始拆分PDF..."

# 拆分为多个部分
pdftk "$INPUT" cat 1-4 output "$OUTPUT_DIR/part1-cover.pdf" 2>/dev/null
pdftk "$INPUT" cat 5-20 output "$OUTPUT_DIR/part2-frameless.pdf" 2>/dev/null
pdftk "$INPUT" cat 21-35 output "$OUTPUT_DIR/part3-bone.pdf" 2>/dev/null
pdftk "$INPUT" cat 36-50 output "$OUTPUT_DIR/part4-hybrid.pdf" 2>/dev/null
pdftk "$INPUT" cat 51-60 output "$OUTPUT_DIR/part5-rear.pdf" 2>/dev/null
pdftk "$INPUT" cat 61-76 output "$OUTPUT_DIR/part6-others.pdf" 2>/dev/null

# 复制完整文件
cp "$INPUT" "$OUTPUT_DIR/hobo-catalog-2025.pdf"

echo "拆分完成！"
ls -lh "$OUTPUT_DIR"
