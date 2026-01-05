#!/bin/bash

# eSafe 자동 실행 스크립트
# 날짜 변수 정의
TARGET_DATE="20251222"

echo "=========================================="
echo "eSafe 자동 실행 시작"
echo "날짜: $TARGET_DATE"
echo "=========================================="

# AM 모드 실행
echo ""
echo "🌅 AM 모드 실행"
echo "=========================================="
python ./esafe.py am 800008 $TARGET_DATE
python ./esafe.py am 800100 $TARGET_DATE
python ./esafe.py am 500038 $TARGET_DATE
python ./esafe.py am 500068 $TARGET_DATE
python ./esafe.py am 500086 $TARGET_DATE
python ./esafe.py am 500874 $TARGET_DATE

echo ""
echo "=========================================="
echo "🌙 PM 모드 실행"
echo "=========================================="
python ./esafe.py pm 500068 $TARGET_DATE
python ./esafe.py pm 500086 $TARGET_DATE

echo ""
echo "=========================================="
echo "✅ 모든 실행이 완료되었습니다!"
echo "=========================================="
