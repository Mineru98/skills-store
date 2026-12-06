# Skills Store

![Skills Store overview](assets/images/skills-store-overview.png)

Codex, Claude Code와 Antigravity에서 사용하는 스킬, 에이전트, 명령을 모아 둔 저장소입니다.

## 빠른 사용

- `visual-companion`: 브라우저 기반 시각 자료와 인터랙티브 목업을 만듭니다.
- `prototype-deploy`: 요구사항별 디자인 프로토타입을 만들고 Tailscale로 정적 배포해 링크를 전달합니다.
- `prune-tests`: 동작을 지키지 않는 테스트를 찾아 정리합니다.
- `herdr`: Herdr 터미널 멀티플렉서의 pane, tab, workspace를 조회하고 제어합니다.
- `kill-process`: 지정한 포트의 프로세스를 종료합니다.
- `commit`: 요청한 범위의 변경 사항을 목적별 커밋으로 나눕니다.
- `audit`: npm 의존성을 감사하고 수정 후 테스트합니다.

세 도구의 스킬은 각 디렉터리에서 관리합니다. `.gemini/skills`는 Claude 스킬을 가리킵니다.

## 저장소 구조

```text
.
├── AGENTS.md
├── LICENSE
├── README.md
├── assets/images/
├── .claude/
│   ├── agents/                 # 현재는 songcopy 에이전트
│   ├── commands/
│   └── skills/                 # Claude Code용 일반 스킬
└── .codex/
    ├── agents/                 # 현재는 songcopy 에이전트
    ├── config.toml
    └── skills/                 # Codex용 일반 스킬
├── .gemini/skills/              # Antigravity용 스킬 링크
└── scripts/link-skills.sh       # 전역 스킬 링크 설치
```

## 설치와 동기화

스킬은 폴더째 심볼릭 링크로 연결합니다. 링크를 걸면 저장소의 변경이 바로 반영됩니다.

```bash
./scripts/link-skills.sh
```

기존 파일이나 다른 곳을 가리키는 링크와 이름이 충돌하면 설치를 중단합니다. 충돌을 해결한 뒤 다시 실행하세요. `~/.gemini/config/skills`는 Antigravity CLI와 앱이 공유합니다.

`SKILL.md`만 복사하지 마세요. references, scripts, flavor별 메타데이터가 빠집니다. 링크는 스킬 폴더 전체를 가리켜야 합니다.

## 개발 환경

- Git
- Node.js 18 이상
- 스킬별 추가 요구사항은 각 `SKILL.md`에 기록합니다.

새 스킬을 추가할 때는 대상 flavor의 디렉터리 구조와 기존 설명 형식을 맞추고, README의 빠른 사용 목록도 함께 갱신합니다.
