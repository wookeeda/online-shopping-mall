# GitHub Issues 자동 생성 스크립트

WBS를 기반으로 GitHub Issues를 자동으로 생성하는 스크립트입니다.

## 필수 요구사항

### 1. GitHub CLI 설치

```bash
# macOS
brew install gh

# Windows (Chocolatey)
choco install gh

# Linux
# https://github.com/cli/cli/blob/trunk/docs/install_linux.md
```

### 2. GitHub CLI 인증

```bash
# GitHub 로그인
gh auth login

# 인증 확인
gh auth status
```

## 사용 방법

### 1. 기본 사용법

```bash
# 현재 저장소에 Issues 생성
cd online-shopping-mall
./scripts/create-issues.sh

# 또는 저장소 지정
./scripts/create-issues.sh myusername/online-shopping-mall
```

### 2. 생성되는 내용

스크립트는 다음을 자동으로 생성합니다:

#### 레이블 (Labels)
- `phase-1`, `phase-2`, `phase-3`, `phase-4`: 프로젝트 단계
- `backend`, `frontend`, `infra`: 작업 유형
- `priority-high`, `priority-medium`, `priority-low`: 우선순위

#### 이슈 (Issues)
- **Phase 1**: 17개 이슈 (Week 1-3)
- **Phase 2**: 26개 이슈 (Week 4-7)
- **Phase 3**: 17개 이슈 (Week 8-10)
- **Phase 4**: 14개 이슈 (Week 11-12)
- **총 74개 이슈**

#### 마일스톤 (Milestones)
- Phase 1: 기반 구축
- Phase 2: 핵심 기능
- Phase 3: 결제/배송
- Phase 4: 테스트/배포

### 3. 실행 예시

```bash
$ ./scripts/create-issues.sh myusername/online-shopping-mall

📦 저장소: myusername/online-shopping-mall
🚀 GitHub Issues 생성을 시작합니다...

🏷️  레이블 생성 중...
✅ 레이블 생성 완료

📝 Issues 생성 중...
✅ 모든 Issues 생성 완료!

📊 생성 통계:
  - Phase 1: ~17개 이슈
  - Phase 2: ~26개 이슈
  - Phase 3: ~17개 이슈
  - Phase 4: ~14개 이슈
  - 총 ~74개 이슈

🔗 Issues 확인: https://github.com/myusername/online-shopping-mall/issues
```

## 이슈 템플릿

각 이슈는 다음 정보를 포함합니다:

```markdown
## 작업 내용
- 구체적인 작업 항목들

## 산출물
- 기대되는 결과물

## 담당
Dev A / Dev B

## 공수
X일
```

## GitHub Projects 연동

### 1. Projects 생성

```bash
# 프로젝트 생성 (Table view)
gh project create \
  --owner myusername \
  --title "온라인 쇼핑몰 MVP" \
  --body "3개월 MVP 개발 프로젝트"
```

### 2. Issues를 Project에 추가

```bash
# 모든 이슈를 프로젝트에 추가
gh issue list --limit 100 --json number --jq '.[].number' | \
  xargs -I {} gh project item-add PROJECT_NUMBER --owner myusername --url https://github.com/myusername/online-shopping-mall/issues/{}
```

### 3. Sprint 설정

GitHub Projects에서:
1. **View → Settings → Fields**
2. **Sprint** 필드 추가 (Iteration type)
3. 3개월 간격으로 12개 Sprint 생성
4. 각 이슈에 Sprint 할당

## 팀원에게 이슈 할당

### 방법 1: 수동 할당

```bash
# 특정 이슈를 Dev A에게 할당
gh issue edit ISSUE_NUMBER --add-assignee devA

# 여러 이슈를 한번에 할당
gh issue list --label "backend" --json number --jq '.[].number' | \
  xargs -I {} gh issue edit {} --add-assignee devA
```

### 방법 2: 자동 할당 스크립트

```bash
# Backend 이슈 → Dev A
gh issue list --label "backend" --limit 100 --json number --jq '.[].number' | \
  xargs -I {} gh issue edit {} --add-assignee devA

# Frontend 이슈 → Dev B
gh issue list --label "frontend" --limit 100 --json number --jq '.[].number' | \
  xargs -I {} gh issue edit {} --add-assignee devB
```

## 고급 사용법

### 1. 특정 Phase만 생성

스크립트를 수정하여 원하는 Phase만 생성할 수 있습니다:

```bash
# Phase 1만 생성하려면 스크립트에서 해당 부분만 실행
sed -n '/Phase 1/,/Phase 2/p' scripts/create-issues.sh | bash
```

### 2. 레이블 커스터마이징

스크립트 상단의 레이블 섹션을 수정:

```bash
gh label create "custom-label" --color "FF0000" --description "Custom" --repo "$REPO"
```

### 3. 이슈 템플릿 수정

스크립트에서 `gh issue create` 명령의 `--body` 부분을 수정:

```bash
gh issue create --repo "$REPO" \
  --title "[Week X] 작업명" \
  --body "## 커스텀 템플릿

  작업 내용...
  " \
  --label "custom-labels"
```

## 트러블슈팅

### 1. Permission denied

```bash
chmod +x scripts/create-issues.sh
```

### 2. gh: command not found

GitHub CLI가 설치되지 않았습니다:
```bash
brew install gh  # macOS
```

### 3. Milestone not found

마일스톤을 먼저 생성해야 합니다:

```bash
# 마일스톤 생성
gh milestone create "Phase 1: 기반 구축" --due-date 2025-01-21

# 또는 스크립트에서 --milestone 옵션 제거
```

### 4. Rate limit 초과

GitHub API는 시간당 요청 제한이 있습니다. 이슈가 많으면 여러 번 나눠서 실행:

```bash
# API 제한 확인
gh api rate_limit

# 잠시 대기 후 재시도
sleep 60
./scripts/create-issues.sh
```

## 이슈 관리 워크플로우

### 1. 주간 Sprint 계획

```bash
# 이번 주 이슈 확인
gh issue list --milestone "Phase 1: 기반 구축" --label "phase-1"

# 우선순위 높은 이슈
gh issue list --label "priority-high"
```

### 2. 진행 중 이슈 추적

```bash
# Dev A의 이슈
gh issue list --assignee devA --state open

# Backend 이슈 중 진행 중
gh issue list --label "backend" --state open
```

### 3. 완료된 이슈 확인

```bash
# 이번 주 완료된 이슈
gh issue list --state closed --limit 10

# Phase 1 완료율 확인
gh issue list --milestone "Phase 1: 기반 구축" --state closed
```

## 참고 자료

- [GitHub CLI 문서](https://cli.github.com/manual/)
- [GitHub Projects 문서](https://docs.github.com/en/issues/planning-and-tracking-with-projects)
- [GitHub Issues 가이드](https://guides.github.com/features/issues/)

## 추가 스크립트

### assign-issues.sh - 이슈 자동 할당

```bash
#!/bin/bash
REPO=$1

# Backend → Dev A
gh issue list --repo "$REPO" --label "backend" --limit 100 --json number --jq '.[].number' | \
  xargs -I {} gh issue edit {} --repo "$REPO" --add-assignee devA

# Frontend → Dev B
gh issue list --repo "$REPO" --label "frontend" --limit 100 --json number --jq '.[].number' | \
  xargs -I {} gh issue edit {} --repo "$REPO" --add-assignee devB

echo "✅ 이슈 할당 완료!"
```

### weekly-report.sh - 주간 진행 리포트

```bash
#!/bin/bash
REPO=$1

echo "📊 주간 진행 리포트"
echo ""
echo "✅ 완료된 이슈:"
gh issue list --repo "$REPO" --state closed --limit 10

echo ""
echo "🚧 진행 중인 이슈:"
gh issue list --repo "$REPO" --assignee "@me" --state open

echo ""
echo "⚠️  우선순위 높은 미완료 이슈:"
gh issue list --repo "$REPO" --label "priority-high" --state open
```

## 라이센스

MIT
