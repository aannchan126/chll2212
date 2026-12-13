#!/bin/bash
cd "$(dirname "$0")"
echo "=================================================="
echo "  CHLL 2212 深夜溫習電台 — 一鍵生成香港廣東話 MP3"
echo "=================================================="
echo ""
if ! command -v python3 &> /dev/null; then
    echo "❌ 找不到 python3！請先安裝 Python 3。"
    read -p "按 Enter 鍵離開..."
    exit 1
fi
echo "正在檢查／安裝 edge-tts 語音套件..."
python3 -m pip install --user -U edge-tts
echo ""
python3 generate_podcast_mp3.py
echo ""
read -p "完成！按 Enter 鍵關閉視窗..."
