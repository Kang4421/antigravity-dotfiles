---
name: find-skill
description: |
  Antigravity 공식 마켓플레이스(search_marketplace) 및 외부(GitHub, 웹 커뮤니티, 스킬 허브 등)에서 사용자가 원하는 작업에 맞는 기존 플러그인·에이전트 스킬을 탐색하고,
  외부 스킬의 경우 Antigravity 표준 규격(SKILL.md)으로 맞춤 변환하여 로컬 또는 전역에 설치·적용한다.
  사용자가 /find-skill 명령어를 호출하거나 "스킬 찾아줘", "스킬 탐색", "외부 스킬 설치", "비슷한 스킬 찾아와서 적용해줘",
  "GitHub에서 스킬 검색해줘" 등 스킬 탐색 및 설치를 요구할 때 활성화한다.
argument-hint: "<찾고자 하는 스킬이나 작업 설명>"
---

# Find Skill (마켓플레이스 및 외부 스킬 탐색·적용)

사용자가 필요로 하는 기능이나 작업 프로세스를 듣고, 먼저 Antigravity 공식 마켓플레이스(`search_marketplace`)를 확인한 뒤, 적합한 항목이 없을 경우 GitHub·웹 커뮤니티에서 검증된 스킬/프롬프트를 탐색하여 Antigravity 환경에 맞게 변환·설치하는 스킬입니다.

---

## 작업 절차 (Workflow)

```mermaid
graph TD
    A[1. 요구사항 파악 및 키워드 수립] --> B[2-A. 공식 마켓플레이스 1차 탐색]
    B -->|적합한 항목 발견| C1[plugin-card 제시 후 종료]
    B -->|적합한 항목 없음 / 외부 요청| C2[2-B. 외부 GitHub/Web 2차 탐색]
    C2 --> D[3. 후보 요약 및 사용자 승인 대기]
    D -->|사용자 승인 및 선택| E[4. Antigravity 규격 변환 및 최적화]
    E --> F[5. 설치 스코프 결정 및 파일 생성]
    F --> G[6. 설치 완료 확인 및 테스트 가이드]
```

### Step 1. 요구사항 파악 및 키워드 수립
1. 사용자가 원하는 기능, 대상 프레임워크/언어, 작업 성격을 분석합니다.
2. 마켓플레이스용 짧은 키워드(1~3개)와 외부 검색용 쿼리를 구성합니다.
   * 외부 주요 탐색 소스 및 검색 전략은 `references/sources.md`를 참고합니다.
   * 예: `site:github.com "SKILL.md" <키워드>`, `site:github.com/sickn33/agentic-awesome-skills <키워드>`

### Step 2-A. Antigravity 마켓플레이스 1차 탐색 (우선)
1. 사용자가 명시적으로 "GitHub에서 찾아줘"라고 제한하지 않은 한, 먼저 `search_marketplace(kind="all", queries=[...])`로 공식/파트너 플러그인 및 스킬을 검색합니다.
2. 요구사항에 딱 맞는 미설치 마켓플레이스 항목이 있으면 `<plugin-card catalog-id="<id>"></plugin-card>`와 1줄 추천 사유를 제시하고, 사용자가 카드로 직접 설치할지 아니면 외부 커스텀 스킬 탐색을 계속할지 확인합니다.
3. 이미 설치된 항목이면 `<plugin-card>` 대신 이미 설치되어 있음을 안내합니다.

### Step 2-B. 외부 스킬 탐색 (GitHub & Web Search)
1. 마켓플레이스에 적합한 항목이 없거나 사용자가 외부 스킬 탐색을 원할 경우, `search_web` 도구로 GitHub 커뮤니티 저장소(`agentic-awesome-skills`, `antigravity-skills` 등) 및 웹을 검색합니다.
2. 유망한 소스의 원문(`SKILL.md`, `CLAUDE.md`, `.cursorrules`, 프롬프트 등)은 `ego-browser` 또는 내장 `browser` 서브에이전트(또는 GitHub raw URL 조회)로 전문을 확인합니다.
3. 최소 2~3개의 유효한 후보를 선별합니다.

### Step 3. 후보 요약 및 사용자 승인 대기
발견한 외부 후보들을 비교 표로 정리하여 사용자에게 제시합니다:

```markdown
### 탐색된 외부 스킬 후보

| 후보 | 스킬명 | 주요 특징 및 기능 | 출처 링크 |
| :--- | :--- | :--- | :--- |
| **A (추천)** | `<skill-a>` | <주요 기능 및 추천 이유> | [GitHub](url) |
| **B** | `<skill-b>` | <다른 방식의 접근 또는 간결한 버전> | [GitHub](url) |

어떤 스킬을 내 환경에 맞게 변환하여 설치할까요? (또는 수정 요청)
```

> [!IMPORTANT]
> 사용자가 특정 후보를 선택하거나 승인하기 전까지는 로컬 파일 생성을 진행하지 마십시오.

### Step 4. Antigravity 규격 변환 및 최적화
사용자가 승인한 스킬을 Antigravity 표준 `SKILL.md` 형식으로 변환합니다:
1. **YAML Frontmatter 작성**:
   * `name`: 소문자, 하이픈(`-`) 조합의 간결한 식별자.
   * `description`: 해당 스킬이 언제 트리거되어야 하는지 명확하고 구체적으로 작성.
2. **Progressive Disclosure 원칙 적용**:
   * 본문은 500줄 이내로 핵심 작업 절차(Workflow)와 체크리스트 위주로 작성.
   * 복잡한 참조 문서나 예제는 `references/` 하위로 분리.
3. **현행 Antigravity 도구 매핑**:
   * 원본 스킬에 타 플랫폼이나 구버전 도구가 명시되어 있다면 현재 Antigravity 표준 도구에 맞게 교체:
     - 파일 읽기/쓰기/수정: `read_file`, `write_file`, `edit_file`
     - 터미널 실행/백그라운드 작업: `run_command`, `manage_task`
     - 웹 검색/마켓플레이스: `search_web`, `search_marketplace`
     - 서브에이전트/브라우저/자동화: `invoke_subagent` (`self`, `research`, `browser`, `image-generator`), `schedule`, `run_workflow`
     - 외부 실브라우징: `ego-browser` (설치 환경 기준)
4. **출처 명시**:
   * `SKILL.md` 하단에 원작자 저장소 링크 및 라이선스/크레딧을 명시.

### Step 5. 설치 스코프 결정 및 파일 생성
1. **설치 위치 판별 (프로젝트 로컬 기본 원칙)**:
   * **기본값 (Default)**: 현재 작업 중인 프로젝트 디렉터리의 로컬 스코프 (`<프로젝트_루트>/.agents/skills/<skill-name>/SKILL.md`)
   * **사용자가 "전역" 또는 "global"을 명시한 경우에만**: `~/.gemini/config/skills/<skill-name>/SKILL.md`
   * **주의**: 사용자 홈 디렉터리(`$HOME\.agents\`)를 프로젝트 폴더로 착각하거나, 전역과 로컬에 중복 복사하는 행위를 절대 금지합니다.
   * 작업 대상 프로젝트 위치가 불명확한 경우, 전역으로 임의 폴백하지 말고 사용자에게 프로젝트 경로를 확인하십시오.
2. `write_file` 도구를 사용하여 스킬 파일 및 부속 디렉터리(`references/` 등)를 생성합니다.

### Step 6. 설치 완료 확인 및 테스트 가이드
1. 설치 완료 후 생성된 클릭 가능한 파일 링크를 사용자에게 안내합니다.
2. 사용자가 방금 설치된 스킬을 즉시 테스트해볼 수 있도록 **테스트 프롬프트 예시 1~2개**를 제공합니다.
