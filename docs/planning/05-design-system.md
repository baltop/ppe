# Design System (디자인 시스템) - VLog

> 최소한의 미니멀 디자인을 위한 기초 디자인 시스템입니다.
> Tailwind CSS 기본 클래스를 활용합니다.

---

## MVP 캡슐

| # | 항목 | 내용 |
|---|------|------|
| 1 | 목표 | 간단한 텍스트 기반 로그를 작성하고 관리하는 시스템 |
| 2 | 페르소나 | 개인 기록을 남기고 싶은 누구나 |
| 3 | 핵심 기능 | FEAT-1: 로그 CRUD + 다중 이미지 첨부 |
| 4 | 성공 지표 (노스스타) | 로그 작성 완료 수 |
| 5 | 입력 지표 | CRUD 기능 완성도 100% |
| 6 | 비기능 요구 | 응답시간 < 1초 |
| 7 | Out-of-scope | 복잡한 애니메이션, 다크 모드 |
| 8 | Top 리스크 | 스타일 일관성 부족 |
| 9 | 완화/실험 | Tailwind 기본 클래스만 사용 |
| 10 | 다음 단계 | 컴포넌트 구현 |

---

## 1. 디자인 철학

### 1.1 핵심 가치

| 가치 | 설명 | 구현 방법 |
|------|------|----------|
| 단순함 | 필요한 것만, 군더더기 없이 | 최소한의 UI 요소, 장식 배제 |
| 가독성 | 콘텐츠에 집중할 수 있는 환경 | 충분한 여백, 적절한 폰트 크기 |
| 일관성 | 예측 가능한 인터페이스 | 동일한 패턴 반복 사용 |

### 1.2 디자인 원칙

1. **콘텐츠 우선**: UI는 콘텐츠를 돋보이게 하는 배경 역할
2. **여백 활용**: 답답하지 않은 시원한 레이아웃
3. **명확한 계층**: 시각적 계층으로 정보 구조화
4. **피드백 제공**: 사용자 액션에 대한 명확한 반응

### 1.3 참고 서비스 (무드보드)

| 서비스 | 참고할 점 | 참고하지 않을 점 |
|--------|----------|-----------------|
| Medium | 깔끔한 타이포그래피, 여백 | 과도한 기능 |
| Bear Notes | 미니멀한 인터페이스 | 복잡한 태그 시스템 |
| iA Writer | 글쓰기 집중 환경 | 마크다운 전용 |

---

## 2. 컬러 팔레트

### 2.1 역할 기반 컬러 (Tailwind 기본)

| 역할 | Tailwind Class | Hex | 사용처 |
|------|----------------|-----|--------|
| **Primary** | `blue-500` | `#3B82F6` | 주요 버튼, 강조 링크 |
| **Primary Hover** | `blue-600` | `#2563EB` | 버튼 호버 상태 |
| **Background** | `gray-100` | `#F3F4F6` | 페이지 전체 배경 |
| **Surface** | `white` | `#FFFFFF` | 카드, 폼 배경 |
| **Text Primary** | `gray-900` | `#111827` | 제목, 본문 |
| **Text Secondary** | `gray-500` | `#6B7280` | 날짜, 부가 정보 |
| **Text Muted** | `gray-400` | `#9CA3AF` | 플레이스홀더 |
| **Border** | `gray-200` | `#E5E7EB` | 입력 필드 테두리 |

### 2.2 피드백 컬러

| 상태 | Tailwind Class | Hex | 사용처 |
|------|----------------|-----|--------|
| **Success** | `green-500` | `#22C55E` | 성공 메시지 배경 |
| **Success Text** | `green-700` | `#15803D` | 성공 메시지 텍스트 |
| **Success BG** | `green-100` | `#DCFCE7` | 성공 알림 배경 |
| **Error** | `red-500` | `#EF4444` | 오류, 삭제 버튼 |
| **Error Text** | `red-700` | `#B91C1C` | 오류 메시지 텍스트 |
| **Error BG** | `red-100` | `#FEE2E2` | 오류 알림 배경 |

### 2.3 다크 모드

- MVP에서는 **라이트 모드만 지원**
- 다크 모드는 v2에서 추가 고려

---

## 3. 타이포그래피

### 3.1 폰트 패밀리

| 용도 | 폰트 | Tailwind Class |
|------|------|----------------|
| 전체 | System UI | `font-sans` (기본) |

> Tailwind 기본 sans-serif 스택 사용:
> `ui-sans-serif, system-ui, sans-serif, "Apple Color Emoji", "Segoe UI Emoji"`

### 3.2 타입 스케일

| 이름 | Tailwind Class | 크기 | 용도 |
|------|----------------|------|------|
| Display | `text-2xl font-bold` | 24px | 페이지 제목 |
| H1 | `text-xl font-semibold` | 20px | 카드 제목 |
| Body | `text-base` | 16px | 본문 텍스트 |
| Small | `text-sm` | 14px | 날짜, 부가 정보 |
| Caption | `text-xs` | 12px | 힌트 텍스트 |

### 3.3 사용 예시

```erb
<%# 페이지 제목 %>
<h1 class="text-2xl font-bold">로그 목록</h1>

<%# 카드 제목 %>
<h2 class="text-xl font-semibold">로그 제목</h2>

<%# 날짜 %>
<p class="text-sm text-gray-500">2024-01-15 14:30</p>

<%# 본문 %>
<p class="text-base text-gray-700">본문 내용...</p>
```

---

## 4. 간격 (Spacing)

### 4.1 간격 토큰

| 이름 | Tailwind | 값 | 용도 |
|------|----------|-----|------|
| xs | `1` | 4px | 아이콘-텍스트 간격 |
| sm | `2` | 8px | 요소 내부 작은 여백 |
| md | `4` | 16px | 기본 여백, 카드 내부 |
| lg | `6` | 24px | 섹션 간 간격 |
| xl | `8` | 32px | 큰 섹션 구분 |

### 4.2 레이아웃 간격

```erb
<%# 컨테이너 %>
<main class="max-w-4xl mx-auto px-4">

<%# 카드 간격 %>
<article class="bg-white p-4 rounded shadow mb-4">

<%# 버튼 그룹 %>
<div class="flex gap-2">
```

---

## 5. 기본 컴포넌트

### 5.1 버튼 (Button)

| 타입 | Tailwind Classes | 용도 |
|------|------------------|------|
| Primary | `bg-blue-500 hover:bg-blue-600 text-white px-4 py-2 rounded` | 주요 액션 (저장, 작성) |
| Secondary | `bg-gray-500 hover:bg-gray-600 text-white px-4 py-2 rounded` | 보조 액션 (수정) |
| Danger | `bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded` | 위험 액션 (삭제) |
| Ghost | `bg-gray-300 hover:bg-gray-400 px-4 py-2 rounded` | 취소, 목록으로 |

**사용 예시:**
```erb
<%# Primary 버튼 %>
<%= f.submit "저장", class: "bg-blue-500 hover:bg-blue-600 text-white px-4 py-2 rounded cursor-pointer" %>

<%# Link 버튼 %>
<%= link_to "수정", edit_post_path(@post), class: "bg-gray-500 hover:bg-gray-600 text-white px-4 py-2 rounded" %>

<%# 삭제 버튼 %>
<%= button_to "삭제", @post, method: :delete, 
    data: { turbo_confirm: "정말 삭제하시겠습니까?" },
    class: "bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded" %>
```

### 5.2 입력 필드 (Input)

| 상태 | Tailwind Classes |
|------|------------------|
| 기본 | `w-full border border-gray-200 rounded p-2` |
| 포커스 | `focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent` |
| 에러 | `border-red-500` |

**사용 예시:**
```erb
<%# 텍스트 입력 %>
<%= f.text_field :title, 
    class: "w-full border border-gray-200 rounded p-2 focus:outline-none focus:ring-2 focus:ring-blue-500" %>

<%# 텍스트 영역 %>
<%= f.text_area :content, rows: 10,
    class: "w-full border border-gray-200 rounded p-2 focus:outline-none focus:ring-2 focus:ring-blue-500" %>
```

### 5.3 카드 (Card)

```erb
<article class="bg-white p-4 rounded shadow">
  <%# 카드 내용 %>
</article>
```

| 속성 | Tailwind Classes | 설명 |
|------|------------------|------|
| 배경 | `bg-white` | 흰색 배경 |
| 여백 | `p-4` | 16px 내부 여백 |
| 모서리 | `rounded` | 둥근 모서리 (4px) |
| 그림자 | `shadow` | 가벼운 그림자 |
| 간격 | `mb-4` | 카드 간 16px 간격 |

### 5.4 알림 메시지 (Flash)

```erb
<%# 성공 메시지 %>
<% if notice %>
  <p class="bg-green-100 text-green-700 p-3 rounded mb-4">
    <%= notice %>
  </p>
<% end %>

<%# 에러 메시지 %>
<% if alert %>
  <p class="bg-red-100 text-red-700 p-3 rounded mb-4">
    <%= alert %>
  </p>
<% end %>
```

### 5.5 네비게이션 (Nav)

```erb
<nav class="bg-white shadow p-4 mb-6">
  <div class="max-w-4xl mx-auto flex justify-between items-center">
    <%= link_to "VLog", root_path, class: "text-xl font-bold" %>
    <%= link_to "새 글 작성", new_post_path, 
        class: "bg-blue-500 hover:bg-blue-600 text-white px-4 py-2 rounded" %>
  </div>
</nav>
```

---

## 6. 레이아웃

### 6.1 기본 레이아웃 구조

```erb
<!DOCTYPE html>
<html>
<head>
  <title>VLog</title>
  <%= csrf_meta_tags %>
  <%= stylesheet_link_tag "tailwind", "data-turbo-track": "reload" %>
</head>
<body class="bg-gray-100 min-h-screen">
  <%# 네비게이션 %>
  <nav class="bg-white shadow p-4 mb-6">
    <div class="max-w-4xl mx-auto flex justify-between items-center">
      <%= link_to "VLog", root_path, class: "text-xl font-bold" %>
      <%= link_to "새 글 작성", new_post_path, 
          class: "bg-blue-500 hover:bg-blue-600 text-white px-4 py-2 rounded" %>
    </div>
  </nav>
  
  <%# 메인 콘텐츠 %>
  <main class="max-w-4xl mx-auto px-4">
    <%# Flash 메시지 %>
    <% if notice %>
      <p class="bg-green-100 text-green-700 p-3 rounded mb-4"><%= notice %></p>
    <% end %>
    
    <%= yield %>
  </main>
</body>
</html>
```

### 6.2 반응형 고려

| 브레이크포인트 | Tailwind | 적용 |
|---------------|----------|------|
| Mobile | 기본 | 단일 열 레이아웃 |
| Tablet+ | `md:` | 이미지 그리드 2열 |

```erb
<%# 이미지 그리드 - 모바일 1열, 태블릿+ 2열 %>
<div class="grid grid-cols-1 md:grid-cols-2 gap-4">
  <% @post.images.each do |image| %>
    <%= image_tag image, class: "w-full rounded" %>
  <% end %>
</div>
```

---

## 7. 접근성 체크리스트

### 7.1 필수 (MVP)

- [x] **색상 대비**: 텍스트/배경 대비율 4.5:1 이상 (gray-900 on white)
- [x] **포커스 표시**: `focus:ring-2` 로 키보드 탐색 시 명확한 표시
- [x] **클릭 영역**: 버튼 최소 44x44px (`px-4 py-2` 기준 충족)
- [x] **에러 표시**: 색상 + 텍스트로 구분
- [x] **폰트 크기**: 본문 16px 이상

### 7.2 권장 (v2)

- [ ] 키보드 전체 탐색
- [ ] 스크린 리더 호환 (ARIA 라벨)
- [ ] 이미지 alt 텍스트

---

## 8. 아이콘

### 8.1 아이콘 라이브러리

MVP에서는 **아이콘 미사용** (텍스트만으로 충분)

필요시 추가 고려:
- Heroicons (Tailwind 공식 추천)
- Lucide Icons

### 8.2 삭제 버튼 (이미지 개별 삭제)

```erb
<%# 텍스트 기반 삭제 버튼 %>
<%= button_to "×", delete_image_post_path(@post, image_id: image.id),
    method: :delete,
    class: "absolute top-1 right-1 bg-red-500 text-white rounded-full w-6 h-6 text-sm" %>
```

---

## 9. 디자인 목업 참조

디자이너가 생성한 HTML 목업 파일들:

| 파일 | 설명 | 경로 |
|------|------|------|
| index.html | 글 목록 페이지 | `design/index.html` |
| show.html | 글 상세 페이지 | `design/show.html` |
| form.html | 작성/수정 폼 | `design/form.html` |
| layout.html | 기본 레이아웃 | `design/layout.html` |

> 브라우저에서 직접 열어 디자인 확인 가능

---

## Decision Log

| 날짜 | 결정 | 이유 |
|------|------|------|
| 2024-01 | Tailwind 기본 클래스만 사용 | 커스텀 CSS 최소화, 일관성 유지 |
| 2024-01 | 아이콘 미사용 | MVP 단순화, 텍스트로 충분 |
| 2024-01 | 라이트 모드만 | MVP 범위 제한, 다크 모드는 v2 |
| 2024-01 | System UI 폰트 | 추가 폰트 로딩 불필요, 성능 |
