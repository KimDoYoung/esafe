# esafe

## 개요

- auto_esafe 프로그램의 파생 프로그램 즉 auto_esafe는 taskschd.msc에 의해서 정해진 시간에 일련의 화면번호에 대해서 동작하는 반면 **esafe는 각 화면을 인자로 받아서 그 화면 번호에 대해서만 동작**
- 동작은 auto_esafe와 완전히 동일하다.
- 버젼은 auto_esafe와 동일하게 한다.

1. eSAFE2019을 실행
2. 공인인증서로 로그인(하드에 존재)
3. 인자로 받은 화면번호에 대해서 파일 다운로드
4. eSAFE2019 종료
5. 다운로드 받은 파일을 ftp서버에 put
6. 조회 조건 공휴일을 제외하고 前日을 구하기 위해서 [공공데이터](https://www.data.go.kr/)의 open api를 사용

## 제약조건

1. 화면 크기 FHD에서 동작
2. 공인인증서는 하드에 존재. (불필요: .env에 설정가능)
3. 공인인증서 사용자 고정 (불필요: .env에 설정가능)

## 기능

1. .env를 사용함. password저장
2. config에 상수 보관
3. log폴더에 auto_esafe_yyyy_mm_dd.log 생성
4. log폴더는 exe파일이 있는 폴더 하위에 log라는 이름으로 만들어짐
5. 매일 특정시간에 동작하는 것을 기본으로 함(window자체 scheduler사용)
6. pyinstaller를 사용하여 exe파일을 만든다.
7. 다운로드 받은 excel은 csv로 변환되어 ftp 서버에 upload된다.

## 개발환경 및 upgrade

- 필요
  - FHD모니터
  - esafe.exe
  - 공인인증서
- git clone
- python -m venv env
- source env/Scripts/activate
- config.py에 버젼번호 변경
- 수정작업
- make.sh

## 개발환경설정

1. git clone
2. uv venv
3. source .venv/Scripts/activate
4. uv sync

## 빌드

- pyinstaller로 exe파일을 만듬
- 가상환경에서 작업해야함(가상환경에서 잘 안됨)
- config.py에서 버젼업
- make.sh

```shell
source .venv/Script/activate
which python
which pip
rm -rf ./dist ./build
pyinstaller  esafe.spec
```

## 설치 및 실행

- esafe.exe를 c:/auto_esafe에 복사한다.
- auto_esafe와 같은 폴더를 사용
- auto_esafe와 같은 .env를 사용
- 2개의 인자를 사용한다. 화면번호, 기준날짜
- 기준날짜는 생략가능하고 생략시 `오늘`이다

```bash
esafe 800008
esafe 800008 20260105
```

## History
