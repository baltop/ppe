# TRD (기술 요구사항 정의서) - VLog

> 개발자/AI 코딩 파트너가 참조하는 기술 문서입니다.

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
| 7 | Out-of-scope | 사용자 인증, 댓글, 카테고리, 페이지네이션 |
| 8 | Top 리스크 | 이미지 저장 공간 부족 |
| 9 | 완화/실험 | 로컬 스토리지 사용, 필요시 클라우드 확장 |
| 10 | 다음 단계 | Rails 프로젝트 생성 |

---

## 1. 시스템 아키텍처

### 1.1 고수준 아키텍처

```
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│     Browser     │────▶│   Rails 8 App   │────▶│    SQLite3      │
│   (Tailwind)    │     │   (Hotwire)     │     │                 │
└─────────────────┘     └────────┬────────┘     └─────────────────┘
                                 │
                                 ▼
                        ┌─────────────────┐
                        │  Active Storage │
                        │  (Local Disk)   │
                        └─────────────────┘
```

### 1.2 컴포넌트 설명

| 컴포넌트 | 역할 | 왜 이 선택? |
|----------|------|-------------|
| Browser | 사용자 인터페이스 | 별도 프론트엔드 프레임워크 불필요 |
| Rails 8 App | 서버 사이드 렌더링 + API | 빠른 개발, Convention over Configuration |
| SQLite3 | 데이터 저장 | 설정 간단, 개발용 적합 |
| Active Storage | 이미지 저장 | Rails 내장, 추가 설정 최소화 |

---

## 2. 권장 기술 스택

### 2.1 백엔드

| 항목 | 선택 | 이유 | 벤더 락인 리스크 |
|------|------|------|-----------------|
| 프레임워크 | Ruby on Rails 8 | 최신 버전, 빠른 개발 | 낮음 |
| 언어 | Ruby 4.x | 최신 버전 사용 | 낮음 |
| ORM | Active Record | Rails 기본 내장 | 낮음 |
| 이미지 처리 | Active Storage | Rails 기본 내장 | 낮음 |
| 이미지 변환 | image_processing gem | 썸네일 생성 등 | 낮음 |

### 2.2 프론트엔드

| 항목 | 선택 | 이유 | 벤더 락인 리스크 |
|------|------|------|-----------------|
| 템플릿 | ERB | Rails 기본, 학습 용이 | 낮음 |
| 스타일링 | Tailwind CSS | 유틸리티 기반, 빠른 개발 | 낮음 |
| JavaScript | Hotwire (Turbo) | Rails 8 기본, SPA 같은 UX | 낮음 |
| 아이콘 | Heroicons | Tailwind 공식 추천 | 낮음 |

### 2.3 데이터베이스

| 항목 | 선택 | 이유 |
|------|------|------|
| 메인 DB | SQLite3 | 개발용, 설정 불필요, 파일 기반 |
| 캐시 | 없음 | MVP에서 불필요 |

### 2.4 인프라

| 항목 | 선택 | 이유 |
|------|------|------|
| 서버 | Puma | Rails 8 기본 웹 서버 |
| 호스팅 | 로컬 개발 | MVP 단계, 배포는 추후 |

---

## 3. 비기능 요구사항

### 3.1 성능

| 항목 | 요구사항 | 측정 방법 |
|------|----------|----------|
| 페이지 로딩 | < 1초 | 브라우저 개발자 도구 |
| 이미지 업로드 | < 3초 (5MB 기준) | 실제 업로드 테스트 |

### 3.2 보안

| 항목 | 요구사항 |
|------|----------|
| 인증 | 없음 (요구사항에서 제외) |
| CSRF 보호 | Rails 기본 CSRF 토큰 사용 |
| 입력 검증 | Strong Parameters 사용 |
| 파일 검증 | 이미지 MIME 타입 검증 |

### 3.3 확장성

| 항목 | 현재 (MVP) | 향후 (v2) |
|------|------------|----------|
| 동시 사용자 | 1명 (개인용) | 필요시 확장 |
| 데이터 용량 | 로컬 디스크 | 클라우드 스토리지 |
| 데이터베이스 | SQLite3 | PostgreSQL |

---

## 4. 외부 API 연동

### 4.1 현재 (MVP)

외부 API 연동 없음 - 모든 기능이 로컬에서 동작

### 4.2 향후 고려 (v2)

| 서비스 | 용도 | 필수/선택 |
|--------|------|----------|
| AWS S3 | 이미지 클라우드 저장 | 선택 |
| Cloudinary | 이미지 최적화/CDN | 선택 |

---

## 5. 접근제어/권한 모델

### 5.1 역할 정의

| 역할 | 설명 | 권한 |
|------|------|------|
| 모든 사용자 | 인증 없음 | 전체 CRUD 권한 |

### 5.2 권한 매트릭스

| 리소스 | 생성 | 조회 | 수정 | 삭제 |
|--------|------|------|------|------|
| Post | O | O | O | O |
| Image | O | O | - | O |

> 인증이 없으므로 모든 사용자가 모든 권한을 가짐

---

## 6. 데이터 생명주기

### 6.1 원칙

- **최소 수집**: 제목, 본문, 이미지만 수집
- **로컬 저장**: 모든 데이터는 로컬에 저장
- **수동 삭제**: 사용자가 직접 삭제

### 6.2 데이터 흐름

```
작성 → 저장 (DB + Storage) → 조회 → 수정/삭제
```

| 데이터 유형 | 저장 위치 | 보존 기간 | 삭제 방식 |
|------------|----------|----------|----------|
| Post 데이터 | SQLite3 | 영구 | 사용자 수동 삭제 |
| 이미지 파일 | storage/ 폴더 | 영구 | Post 삭제 시 자동 또는 개별 삭제 |

---

## 7. API 설계 (RESTful Routes)

### 7.1 라우팅 테이블

| Method | URL | Controller#Action | 설명 |
|--------|-----|-------------------|------|
| GET | / | posts#index | 홈 (글 목록) |
| GET | /posts | posts#index | 글 목록 |
| GET | /posts/new | posts#new | 새 글 작성 폼 |
| POST | /posts | posts#create | 글 저장 |
| GET | /posts/:id | posts#show | 글 상세 보기 |
| GET | /posts/:id/edit | posts#edit | 글 수정 폼 |
| PATCH/PUT | /posts/:id | posts#update | 글 수정 |
| DELETE | /posts/:id | posts#destroy | 글 삭제 |
| DELETE | /posts/:id/delete_image | posts#delete_image | 개별 이미지 삭제 |

### 7.2 routes.rb 설정

```ruby
Rails.application.routes.draw do
  root "posts#index"
  
  resources :posts do
    member do
      delete :delete_image
    end
  end
end
```

### 7.3 응답 형식

모든 응답은 HTML (서버 사이드 렌더링)

**성공 시:**
- 생성/수정: 해당 Post 상세 페이지로 리다이렉트 + Flash 메시지
- 삭제: 목록 페이지로 리다이렉트 + Flash 메시지

**실패 시:**
- 유효성 검사 실패: 폼 페이지 다시 렌더링 + 에러 메시지 표시

---

## 8. 테스트 전략

### 8.1 테스트 도구

| 도구 | 용도 |
|------|------|
| Minitest | Rails 기본 테스트 프레임워크 |
| Fixtures | 테스트 데이터 |
| System Tests | 브라우저 통합 테스트 |

### 8.2 테스트 범위

| 레벨 | 대상 | 커버리지 목표 |
|------|------|-------------|
| Model | Post 모델 유효성 검사 | 100% |
| Controller | CRUD 액션 | 100% |
| System | 주요 사용자 흐름 | 핵심 경로 |

### 8.3 테스트 명령어

```bash
# 전체 테스트
rails test

# 모델 테스트
rails test:models

# 시스템 테스트
rails test:system
```

---

## 9. 개발 환경 설정

### 9.1 필수 요구사항

| 도구 | 버전 | 설치 확인 |
|------|------|----------|
| Ruby | 4.x | `ruby -v` |
| Rails | 8.x | `rails -v` |
| SQLite3 | 3.x | `sqlite3 --version` |
| Node.js | 18+ | `node -v` (Tailwind 빌드용) |

### 9.2 프로젝트 생성 명령어

```bash
# Rails 프로젝트 생성 (Tailwind CSS 포함)
rails new ppe --css=tailwind

# 디렉토리 이동
cd ppe

# Active Storage 설치
rails active_storage:install

# 데이터베이스 생성
rails db:create
rails db:migrate

# 서버 실행
rails server
```

### 9.3 주요 Gem 의존성

```ruby
# Gemfile
source "https://rubygems.org"

ruby "4.0.0"

gem "rails", "~> 8.0"
gem "sqlite3"
gem "puma"
gem "tailwindcss-rails"
gem "image_processing", "~> 1.2"  # 이미지 리사이즈
```

---

## Decision Log

| 날짜 | 결정 | 이유 |
|------|------|------|
| 2024-01 | Rails 8 선택 | 최신 버전 학습, Hotwire 기본 포함 |
| 2024-01 | Ruby 4 선택 | 사용자 요구사항 |
| 2024-01 | SQLite3 선택 | 개발 환경 간소화, 별도 DB 서버 불필요 |
| 2024-01 | Active Storage 선택 | Rails 내장, 추가 설정 최소화 |
| 2024-01 | Tailwind CSS 선택 | 빠른 스타일링, 사용자 요구사항 |
| 2024-01 | ERB 템플릿 선택 | Rails 기본, 학습 곡선 낮음 |
