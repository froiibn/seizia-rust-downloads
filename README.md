# Seizia Rust CLI 다운로드

GitHub 계정 없이 **최신 정식 버전**을 설치할 수 있습니다. 명령에 버전을 넣지 않아도 되며, 설치에 Rust, Node.js, GitHub CLI가 필요하지 않습니다. [최신 실행 파일과 체크섬](https://github.com/froiibn/seizia-rust-downloads/releases/latest)

`1.1.0`부터 새 배포는 정식 버전을 사용합니다. Qwen 등 모델 답변 앞의 추론 영역과 남은 닫는 태그를 공통 응답 처리에서 분리하며, 정리된 답변을 화면·새 기록·작업 결과 검증에 전달합니다. 코드 예시·JSON 문자열·도구 인수와 결과는 일괄 치환하지 않습니다.

작업자는 역할별 도구만 사용합니다. 다른 기능이 필요하면 메인이 지원 작업을 배정하고 결과를 검증한 뒤 기존 작업자가 이어서 진행합니다.

정식 **1.1.1**에서는 작업 중 승인이 필요해지면 **승인하시겠습니까?** 화면을 자동으로 표시합니다. 실행 내용과 이유를 확인하고 방향키로 **승인 / 거절 / 나중에 결정**을 고른 뒤 Enter를 누르세요. 기본 선택은 나중에 결정이며 Esc로 보류한 요청은 `/approvals`로 다시 확인합니다. 메인이 답변하는 중에도 승인할 수 있고, 작성 중이던 입력은 보존합니다. 여러 요청은 하나씩 처리합니다.

작업별 권한은 `/task-permissions 작업ID ask|auto|plan`으로 변경합니다. `ask`는 필요한 실행마다 확인, `auto`는 배정된 역할 안에서 자동 승인, `plan`은 읽기 전용입니다. 권한 상향은 사용자의 결정이 필요하며 역할별 도구·MCP 서버·OS 권한 제한은 유지됩니다.

## Windows x64

설치하거나 업데이트할 컴퓨터에서 Seizia를 종료하세요. `Win + R` → `powershell` → Enter를 누른 뒤 아래 한 줄 전체를 붙여넣으세요.

```powershell
irm https://raw.githubusercontent.com/froiibn/seizia-rust-downloads/main/install-seizia.ps1 | iex
```

설치 스크립트가 최신 정식 버전을 조회하고, 실행 파일과 체크섬을 검증해 설치합니다. 모델 연결 설정과 대화 기록은 별도 폴더에 유지됩니다.

## macOS와 Linux — 버전 입력 없이 최신 정식 버전 설치

아래 명령에는 버전을 추가하지 않아도 됩니다. 최신 정식 버전을 자동으로 조회하며, macOS Apple Silicon·Intel과 Linux x64를 자동으로 구분합니다.

```sh
curl -fsSL https://raw.githubusercontent.com/froiibn/seizia-rust-downloads/main/install-seizia.sh | sh
```

## 설치 후 실행

Windows는 설치가 끝난 뒤 **새 터미널**을 열고 실행하세요.

```powershell
seizia
```

macOS·Linux는 아래 명령으로 바로 실행할 수 있습니다.

```sh
"$HOME/.local/bin/seizia"
```

현재 터미널에서 짧은 `seizia` 명령을 사용하려면 설치 경로를 PATH에 추가하세요. 이후 터미널에도 유지하려면 사용하는 셸의 시작 설정에 같은 PATH 설정을 넣습니다.

```sh
export PATH="$HOME/.local/bin:$PATH"
seizia
```

버전 확인은 실행 명령 뒤에 `--version`을 붙이면 됩니다.

## 자동 업데이트

공개 설치 스크립트로 설치한 `v0.1.0-test.2`~`v0.1.0-test.4`도 정식 버전으로 자동 업데이트할 수 있습니다. Seizia를 다시 열어 업데이트 확인을 시작하세요. 오른쪽 아래에 녹색으로 **업데이트 준비 완료 · 재시작 시 적용**이 뜨면 종료 후 다시 실행합니다. 실행 중인 앱은 6시간마다 확인합니다. 정식 버전 설치 후에는 더 높은 정식 버전으로 업데이트하며 사전 릴리스는 선택하지 않습니다. `v0.1.0-test.1` 사용자는 위 명령으로 최신 버전을 한 번 직접 설치해야 자동 업데이트를 사용할 수 있습니다.
