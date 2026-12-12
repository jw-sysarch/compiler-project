# C-Minus 컴파일러 프런트엔드

컴파일러 수업 과제로, 배포된 TINY 예제 소스를 바탕으로 C-Minus 컴파일러의 프런트엔드를 C로 구현한다. 과제 범위는 어휘 분석, 구문 분석과 추상 구문 트리(AST) 생성, 의미 분석까지다.

## 과제 단계

| 단계 | 구현 내용 | 검증 기준 |
| --- | --- | --- |
| Project 1 · 어휘 분석 | C로 직접 작성한 스캐너와 Flex 스캐너를 각각 구현한다. 두 스캐너는 키워드, 식별자, 숫자, 기호를 토큰으로 반환하고 공백과 블록 주석을 건너뛴다. | `cminus_cimpl`과 `cminus_lex`의 출력을 각각 배포 기대 출력과 비교한다. 토큰 순서, 줄 번호, EOF, 탭과 공백까지 확인한다. |
| Project 2 · 구문 분석 | Project 1의 Flex 스캐너를 연결하고, Bison 문법과 규칙별 동작으로 AST를 만든다. | AST의 노드와 계층 구조를 기대 출력과 비교하고 Bison 충돌이 0개인지 확인한다. |
| Project 3 · 의미 분석 | 심볼 테이블에서 전역·함수·블록 스코프를 관리하고 선언 순서, 타입, 함수 호출과 반환, 배열 사용을 검사한다. | 정상 입력과 오류 입력을 실행해 오류 문구와 줄 번호를 배포 기준과 비교한다. |

## 저장소 구조

| 경로 | 내용 |
| --- | --- |
| [`work/Dockerfile`](work/Dockerfile) | GCC, Make, Flex, Bison을 포함한 Ubuntu 22.04 기반 개발 환경 |
| [`work/skeleton.tar.gz`](work/skeleton.tar.gz) | 배포된 TINY 예제 소스 압축 파일 |
| [`work/compiler_project/`](work/compiler_project/) | 압축을 푼 소스 디렉터리. C 스캐너 `scan.c`와 Flex 규칙 `lex/cminus.l`이 있다. |
| [`1_Scanner_Makefile_Testcase/`](1_Scanner_Makefile_Testcase/) | Project 1 배포 Makefile, 입력 `test.*.txt`, 기대 출력 `result.*.txt` |

## Project 1 시작점

1. `work/compiler_project/Makefile`로 빌드한다. `cminus_lex` 타깃은 `lex/cminus.l`에서 `lex.yy.c`를 생성한다.
2. `main.c`를 스캐너 모드로 설정하고, `globals.h`의 토큰 정의와 `util.c`의 토큰 출력 형식을 C-Minus에 맞춘다. `scan.c`를 먼저 구현하고 같은 토큰 규칙을 `lex/cminus.l`에 옮긴다.
3. Docker에서 `cminus_cimpl`과 `cminus_lex`를 빌드한다. 테스트 디렉터리에서 각 실행 파일에 `./test.1.txt`와 `./test.2.txt`를 전달하고 해당 `result.*.txt`와 비교한다. 입력 경로도 출력 머리말에 포함된다.

과제의 상세 요구사항은 LMS의 `Project Overview.pdf`를 참고한다. Project 3의 빌드 타깃, 제출 파일 목록, 압축 형식과 마감은 LMS 공지와 배포 Makefile을 따른다.
