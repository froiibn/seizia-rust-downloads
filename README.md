# Seizia Rust CLI 다운로드

GitHub 계정 없이 **최신 정식 버전**을 설치할 수 있습니다. 명령에 버전을 넣지 않아도 되며, 설치에 Rust, Node.js, GitHub CLI가 필요하지 않습니다. [최신 실행 파일과 체크섬](https://github.com/froiibn/seizia-rust-downloads/releases/latest)

`1.1.0`부터 새 배포는 정식 버전을 사용합니다. Qwen 등 모델 답변 앞의 추론 영역과 남은 닫는 태그를 공통 응답 처리에서 분리하며, 정리된 답변을 화면·새 기록·작업 결과 검증에 전달합니다. 코드 예시·JSON 문자열·도구 인수와 결과는 일괄 치환하지 않습니다.

작업자는 역할별 도구만 사용합니다. 다른 기능이 필요하면 메인이 지원 작업을 배정하고 결과를 검증한 뒤 기존 작업자가 이어서 진행합니다.

## Windows x64

설치하거나 업데이트할 컴퓨터에서 Seizia를 종료하세요. `Win + R` → `powershell` → Enter를 누른 뒤 아래 한 줄 전체를 붙여넣으세요.

```powershell
& ([scriptblock]::Create((New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/froiibn/seizia-rust-downloads/main/install-seizia.ps1')))
```

설치 스크립트가 최신 정식 버전을 조회하고, 해당 버전의 실행 파일과 체크섬을 검증해 설치합니다. 설치 후 **새 터미널**에서 `seizia --version`으로 버전을 확인하고 `seizia`를 실행하세요. 모델 연결 설정과 대화 기록은 설치 파일과 별도 폴더에 유지됩니다. 특정 버전을 설치할 때만 위 명령 끝에 `-Version v1.1.0`처럼 추가하면 됩니다. `v0.1.0-test.1` 사용자는 최신 버전을 한 번 직접 설치해야 자동 업데이트를 사용할 수 있습니다.

공개 설치 스크립트로 설치한 `v0.1.0-test.2`~`v0.1.0-test.4`도 정식 버전으로 자동 업데이트할 수 있습니다. Seizia를 다시 열어 업데이트 확인을 시작하세요. 오른쪽 아래에 녹색으로 **업데이트 준비 완료 · 재시작 시 적용**이 뜨면 종료 후 다시 실행합니다. 실행 중인 앱은 6시간마다 확인합니다. 정식 버전 설치 후에는 더 높은 정식 버전으로 업데이트하며 사전 릴리스는 선택하지 않습니다.

## macOS와 Linux — 버전 입력 없이 최신 정식 버전 설치

아래 명령에는 버전을 추가하지 않아도 됩니다. 최신 정식 버전을 자동으로 조회하며, macOS Apple Silicon·Intel과 Linux x64를 자동으로 구분합니다.

```sh
installer="$(mktemp)"
curl -q -fLsS 'https://raw.githubusercontent.com/froiibn/seizia-rust-downloads/main/install-seizia.sh' -o "$installer" &&
  sh "$installer" &&
  export PATH="$HOME/.local/bin:$PATH" &&
  seizia --version
rm -f "$installer"
```

`seizia`를 실행하세요. 이후 터미널에서도 명령을 쓰려면 `~/.local/bin`이 셸의 `PATH`에 있어야 합니다.

기본 설치는 위 명령을 그대로 사용하세요. 실행할 때마다 최신 정식 버전을 선택하며 사전 릴리스는 자동 선택하지 않습니다. 실행 파일과 체크섬은 같은 릴리스에서 받습니다. 설치 스크립트의 버전 인수는 특정 과거 버전을 고정하려는 경우에만 사용하는 선택 기능입니다.
