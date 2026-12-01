## 작업 요약

미사용 스킬 5개를 삭제하고, `commit` 스킬을 `skills` 로 개명했습니다. README 의 빠른 사용 목록과 설치 안내도 이 결과에 맞췄습니다.

## 캡처를 생략한 이유

문서·설정만 바뀌었습니다. 화면 동작이 없으므로 전후 화면 캡처와 측정은 의미가 없어 생략했습니다. 대신 아래 변경 근거와 명령 출력으로 확인합니다.

## 변경 근거

- 삭제: `.claude/skills/commands-creator`, `.claude/skills/install-skill`, `.claude/skills/irasutoya-search`, `.codex/skills/install-skill`, `.codex/skills/irasutoya-search`, `.codex/skills/loop`, `.codex/skills/schedule`
- 개명: `.codex/skills/commit` → `.codex/skills/skills` (SKILL.md name 과 openai.yaml 의 표시 이름, 기본 프롬프트 포함)
- README: 빠른 사용 목록에서 삭제 스킬을 빼고 `skills` 를 넣었습니다. 설치 안내는 `install-skill` 대신 심볼릭 링크 방식으로 바꿨습니다.

## 변경 파일

- `.claude/skills/*` 3개 스킬 삭제
- `.codex/skills/*` 4개 스킬 삭제, `commit` → `skills` 개명
- `README.md`

커밋은 3개입니다. `9e786b2` 는 스킬 삭제, `7a18256` 은 개명, `86bfa2d` 는 README 입니다.

## 검증

- `ls .claude/skills .codex/skills` 결과 삭제 대상 7개가 없고, `skills` 디렉터리가 있습니다.
- `.codex/skills/skills/SKILL.md` 의 name 이 `skills` 입니다.
- README 에서 삭제 스킬 이름과 `commit` 안내를 검색한 결과 0건입니다.
- 커밋마다 `issue-start guard` 를 통과했습니다.
- 코드 리뷰(issue-review): 대상 파일 1개, 지적 0건(critical 0 / high 0 / medium 0 / low 1).

## 남은 이슈

- 리뷰 low 지적: `display_name` 이 `Skills` 로 바뀌어 이름만 보면 커밋 기능이 드러나지 않습니다. 이슈 요구사항에 따른 결과이므로 그대로 둡니다.
