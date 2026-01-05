# -*- mode: python ; coding: utf-8 -*-
import re
import os
from dotenv import load_dotenv

# .env 파일 로드
load_dotenv('.env')

# config.py에서 VERSION 추출
with open('config.py', 'r', encoding='utf-8') as f:
    content = f.read()
    version_match = re.search(r"VERSION\s*=\s*['\"]([^'\"]+)['\"]", content)
    VERSION = version_match.group(1) if version_match else '1.0'

block_cipher = None

a = Analysis(
    ['esafe.py'],
    pathex=['.'],
    binaries=[],
    datas=[
        ('images', 'images'),
        ('config.py', '.'),
        ('logger.py', '.'),
        ('path_utils.py', '.'),
    ],
    hiddenimports=[],
    hookspath=[],
    runtime_hooks=[],
    excludes=[],
    noarchive=False,
)

pyz = PYZ(a.pure, a.zipped_data, cipher=block_cipher)

exe = EXE(
    pyz,
    a.scripts,
    a.binaries,
    a.zipfiles,
    a.datas,
    exclude_binaries=False,
    name=f'eSafe_{VERSION}',
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=True,
    console=True,
    onefile=True,
)
