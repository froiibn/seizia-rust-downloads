# Seizia Rust CLI 다운로드

GitHub 계정 없이 정식 버전 `1.1.0`을 설치할 수 있습니다. 설치에 Rust, Node.js, GitHub CLI가 필요하지 않습니다. [실행 파일과 체크섬](https://github.com/froiibn/seizia-rust-downloads/releases/tag/v1.1.0)

`1.1.0`부터 새 배포는 정식 버전을 사용합니다. Qwen 등 모델 답변 앞의 추론 영역과 남은 닫는 태그를 공통 응답 처리에서 분리하며, 정리된 답변을 화면·새 기록·작업 결과 검증에 전달합니다. 코드 예시·JSON 문자열·도구 인수와 결과는 일괄 치환하지 않습니다.

작업자는 역할별 도구만 사용합니다. 다른 기능이 필요하면 메인이 지원 작업을 배정하고 결과를 검증한 뒤 기존 작업자가 이어서 진행합니다.

## Windows x64

설치하거나 업데이트할 컴퓨터에서 Seizia를 종료하세요. `Win + R` → `powershell` → Enter를 누른 뒤 아래 한 줄 전체를 붙여넣으세요.

```powershell
& ([scriptblock]::Create((New-Object Net.WebClient).DownloadString('https://github.com/froiibn/seizia-rust-downloads/releases/download/v1.1.0/install-seizia.ps1'))) -Version 'v1.1.0'
```

설치 후 새 터미널에서 `seizia`를 실행합니다. `seizia --version`의 결과가 `seizia v1.1.0`인지 확인하세요. 모델 연결 설정과 대화 기록은 설치 파일과 별도 폴더에 유지됩니다. `v0.1.0-test.1` 사용자는 이 버전을 한 번 직접 설치해야 자동 업데이트를 사용할 수 있습니다.

공개 설치 스크립트로 설치한 `v0.1.0-test.2`~`v0.1.0-test.4`도 정식 버전으로 자동 업데이트할 수 있습니다. Seizia를 다시 열어 업데이트 확인을 시작하세요. 오른쪽 아래에 녹색으로 **업데이트 준비 완료 · 재시작 시 적용**이 뜨면 종료 후 다시 실행합니다. 실행 중인 앱은 6시간마다 확인합니다. 정식 버전 설치 후에는 더 높은 정식 버전으로 업데이트하며 사전 릴리스는 선택하지 않습니다.

## macOS와 Linux

macOS는 Apple Silicon과 Intel을, Linux는 x64를 지원합니다.

```sh
installer="$(mktemp)"
curl -q -fLsS 'https://github.com/froiibn/seizia-rust-downloads/releases/download/v1.1.0/install-seizia.sh' -o "$installer" &&
  sh "$installer" v1.1.0 &&
  export PATH="$HOME/.local/bin:$PATH" &&
  seizia --version
rm -f "$installer"
```

`seizia`를 실행하세요. 이후 터미널에서도 명령을 쓰려면 `~/.local/bin`이 셸의 `PATH`에 있어야 합니다.
