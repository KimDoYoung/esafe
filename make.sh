#!/bin/bash

# 1. 기존 빌드 폴더 삭제
echo ">>> 기존 빌드 폴더 삭제 중..."
rm -rf ./dist ./build

# 2. 현재 폴더의 .env 파일 확인 및 로드
echo ">>> .env 파일 확인 중..."
if [ -f ".env" ]; then
    export $(cat .env | grep -v '#' | xargs)
    echo "✓ .env 파일 로드 완료"
else
    echo "⚠️  .env 파일이 없습니다. PROGRAM_PATH 환경변수를 수동으로 설정하세요."
fi

# 3. config.py에서 VERSION 값을 추출
echo ">>> config.py에서 버전 정보 추출..."
VERSION=$(grep 'VERSION =' config.py | cut -d '"' -f2)
echo "🔹 추출된 버전: $VERSION"

# 4. PyInstaller 빌드 실행
echo ">>> PyInstaller 실행 중..."
pyinstaller --clean eSafe.spec

# 6. C:/tmp/esafe 폴더 정리
TARGET_DIR="$HOME/tmp/esafe"
echo ">>> $TARGET_DIR 내부 파일 삭제 중..."
rm -rf "$TARGET_DIR"/*
mkdir -p "$TARGET_DIR"

# 7. 생성된 exe 파일 복사
echo ">>> 빌드된 실행 파일 복사 중..."
cp "./dist/eSafe_$VERSION.exe" "$TARGET_DIR/"

# 8. 현재 폴더의 .env 파일 복사
echo ">>> .env 파일 복사 중..."
cp ".env" "$TARGET_DIR/"


# VERSION 값 치환 후 CP949(ASCII)로 변환하여 저장
sed "s/^set VERSION=.*/set VERSION=$VERSION/" run_esafe.bat | iconv -f UTF-8 -t CP949 > "$TARGET_DIR/run_esafe.bat"

echo "-----------------------------"
echo "✅ 빌드 및 배포 완료!!!"
echo "$TARGET_DIR 폴더를 확인하세요"
echo "-----------------------------"
