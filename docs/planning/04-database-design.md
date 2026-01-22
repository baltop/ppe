# Database Design (데이터베이스 설계) - VLog

> Mermaid ERD로 주요 엔티티와 관계를 표현합니다.
> Active Storage를 활용한 이미지 저장 구조를 포함합니다.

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
| 9 | 완화/실험 | 로컬 스토리지 사용 |
| 10 | 다음 단계 | Rails 프로젝트 생성 |

---

## 1. ERD (Entity Relationship Diagram)

```mermaid
erDiagram
    %% FEAT-1: 로그 관리
    POST {
        integer id PK "고유 식별자"
        string title "제목 (필수, 최대 255자)"
        text content "본문 (필수)"
        datetime created_at "작성일"
        datetime updated_at "수정일"
    }

    %% Active Storage: 파일 메타데이터
    ACTIVE_STORAGE_BLOB {
        integer id PK "고유 식별자"
        string key UK "파일 고유 키"
        string filename "원본 파일명"
        string content_type "MIME 타입"
        text metadata "추가 메타데이터 (JSON)"
        string service_name "스토리지 서비스명"
        bigint byte_size "파일 크기 (bytes)"
        string checksum "MD5 체크섬"
        datetime created_at "생성일"
    }

    %% Active Storage: 다형성 연결 테이블
    ACTIVE_STORAGE_ATTACHMENT {
        integer id PK "고유 식별자"
        string name "첨부 이름 (images)"
        string record_type "연결 모델 (Post)"
        integer record_id FK "연결 레코드 ID"
        integer blob_id FK "Blob ID"
        datetime created_at "생성일"
    }

    %% 관계 정의
    POST ||--o{ ACTIVE_STORAGE_ATTACHMENT : "has_many_attached :images"
    ACTIVE_STORAGE_ATTACHMENT }o--|| ACTIVE_STORAGE_BLOB : "belongs_to :blob"
```

---

## 2. 엔티티 상세 정의

### 2.1 POST (로그) - FEAT-1

| 컬럼 | 타입 | 제약조건 | 설명 |
|------|------|----------|------|
| id | INTEGER | PK, AUTO INCREMENT | 고유 식별자 |
| title | VARCHAR(255) | NOT NULL | 로그 제목 |
| content | TEXT | NOT NULL | 로그 본문 |
| created_at | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | 작성일시 |
| updated_at | DATETIME | NOT NULL | 최종 수정일시 |

**인덱스:**
- `PRIMARY KEY (id)`
- `INDEX idx_posts_created_at ON posts(created_at DESC)` - 최신순 정렬용

**Rails 모델:**
```ruby
# app/models/post.rb
class Post < ApplicationRecord
  has_many_attached :images
  
  validates :title, presence: true, length: { maximum: 255 }
  validates :content, presence: true
  
  default_scope { order(created_at: :desc) }
end
```

### 2.2 ACTIVE_STORAGE_BLOB (파일 메타데이터)

> Rails Active Storage에서 자동 생성되는 테이블

| 컬럼 | 타입 | 제약조건 | 설명 |
|------|------|----------|------|
| id | INTEGER | PK, AUTO INCREMENT | 고유 식별자 |
| key | VARCHAR(255) | UNIQUE, NOT NULL | 파일 저장 키 |
| filename | VARCHAR(255) | NOT NULL | 원본 파일명 |
| content_type | VARCHAR(255) | | MIME 타입 (image/jpeg 등) |
| metadata | TEXT | | JSON 형태 메타데이터 |
| service_name | VARCHAR(255) | NOT NULL | 스토리지 서비스 (local) |
| byte_size | BIGINT | NOT NULL | 파일 크기 |
| checksum | VARCHAR(255) | | MD5 체크섬 |
| created_at | DATETIME | NOT NULL | 생성일시 |

### 2.3 ACTIVE_STORAGE_ATTACHMENT (연결 테이블)

> Rails Active Storage에서 자동 생성되는 다형성 연결 테이블

| 컬럼 | 타입 | 제약조건 | 설명 |
|------|------|----------|------|
| id | INTEGER | PK, AUTO INCREMENT | 고유 식별자 |
| name | VARCHAR(255) | NOT NULL | 첨부 이름 ("images") |
| record_type | VARCHAR(255) | NOT NULL | 연결된 모델 ("Post") |
| record_id | INTEGER | NOT NULL | 연결된 레코드 ID |
| blob_id | INTEGER | FK → blobs.id, NOT NULL | Blob 참조 |
| created_at | DATETIME | NOT NULL | 생성일시 |

**인덱스:**
- `UNIQUE INDEX index_active_storage_attachments_uniqueness ON (record_type, record_id, name, blob_id)`
- `INDEX index_active_storage_attachments_on_blob_id ON (blob_id)`

---

## 3. 마이그레이션 파일

### 3.1 posts 테이블 생성

```ruby
# db/migrate/XXXXXXXXXXXXXX_create_posts.rb
class CreatePosts < ActiveRecord::Migration[8.0]
  def change
    create_table :posts do |t|
      t.string :title, null: false
      t.text :content, null: false

      t.timestamps
    end

    add_index :posts, :created_at, order: { created_at: :desc }
  end
end
```

### 3.2 Active Storage 테이블 생성

```bash
# 명령어로 자동 생성
rails active_storage:install
rails db:migrate
```

생성되는 마이그레이션:
```ruby
# db/migrate/XXXXXXXXXXXXXX_create_active_storage_tables.active_storage.rb
class CreateActiveStorageTables < ActiveRecord::Migration[8.0]
  def change
    create_table :active_storage_blobs do |t|
      t.string   :key,          null: false
      t.string   :filename,     null: false
      t.string   :content_type
      t.text     :metadata
      t.string   :service_name, null: false
      t.bigint   :byte_size,    null: false
      t.string   :checksum

      t.datetime :created_at, null: false

      t.index [:key], unique: true
    end

    create_table :active_storage_attachments do |t|
      t.string     :name,     null: false
      t.references :record,   null: false, polymorphic: true, index: false
      t.references :blob,     null: false

      t.datetime :created_at, null: false

      t.index [:record_type, :record_id, :name, :blob_id],
              name: "index_active_storage_attachments_uniqueness",
              unique: true
      t.foreign_key :active_storage_blobs, column: :blob_id
    end

    create_table :active_storage_variant_records do |t|
      t.belongs_to :blob, null: false,
                   index: false,
                   foreign_key: { to_table: :active_storage_blobs }
      t.string :variation_digest, null: false

      t.index [:blob_id, :variation_digest],
              name: "index_active_storage_variant_records_uniqueness",
              unique: true
    end
  end
end
```

---

## 4. 관계 정의

| 부모 | 자식 | 관계 | 설명 |
|------|------|------|------|
| Post | ActiveStorage::Attachment | 1:N | 하나의 Post는 여러 이미지를 가질 수 있음 |
| ActiveStorage::Blob | ActiveStorage::Attachment | 1:N | 하나의 Blob은 여러 Attachment에 연결 가능 |

### 관계 다이어그램

```
Post (1) ──────────────── (N) Attachment (N) ──────────────── (1) Blob
         has_many_attached                   belongs_to
              :images                           :blob
```

---

## 5. 데이터 생명주기

### 5.1 데이터 흐름

```
┌─────────┐     ┌─────────────┐     ┌─────────────┐
│  작성   │────▶│   저장      │────▶│   조회      │
│         │     │ Post + Blob │     │             │
└─────────┘     └─────────────┘     └──────┬──────┘
                                           │
                      ┌────────────────────┴────────────────────┐
                      ▼                                         ▼
               ┌─────────────┐                           ┌─────────────┐
               │   수정      │                           │   삭제      │
               │             │                           │ Post + Blob │
               └─────────────┘                           └─────────────┘
```

### 5.2 삭제 정책

| 엔티티 | 삭제 시점 | 삭제 방식 | 연관 데이터 |
|--------|----------|----------|------------|
| Post | 사용자 요청 | Hard Delete | 첨부 이미지 자동 삭제 |
| Attachment | Post 삭제 또는 개별 삭제 | Hard Delete | Blob도 삭제 |
| Blob | Attachment 삭제 시 | 자동 삭제 | 실제 파일도 삭제 |

### 5.3 이미지 삭제 코드

```ruby
# Post 삭제 시 - 자동으로 images도 삭제됨
post.destroy

# 개별 이미지 삭제
image = post.images.find(params[:image_id])
image.purge  # Blob과 실제 파일도 함께 삭제
```

---

## 6. 스토리지 설정

### 6.1 config/storage.yml

```yaml
# 로컬 개발용
local:
  service: Disk
  root: <%= Rails.root.join("storage") %>

# 테스트용
test:
  service: Disk
  root: <%= Rails.root.join("tmp/storage") %>
```

### 6.2 config/environments/development.rb

```ruby
# Active Storage 서비스 설정
config.active_storage.service = :local
```

### 6.3 파일 저장 구조

```
storage/
├── ab/
│   └── cd/
│       └── abcd1234...  # 실제 이미지 파일
├── ef/
│   └── gh/
│       └── efgh5678...
└── ...
```

---

## 7. 쿼리 예시

### 7.1 모든 Post 조회 (최신순)

```ruby
# default_scope 적용으로 자동 정렬
Post.all
# SELECT * FROM posts ORDER BY created_at DESC
```

### 7.2 Post와 이미지 함께 조회 (N+1 방지)

```ruby
Post.with_attached_images.all
# SELECT * FROM posts ORDER BY created_at DESC
# SELECT * FROM active_storage_attachments WHERE record_type = 'Post' AND record_id IN (...)
# SELECT * FROM active_storage_blobs WHERE id IN (...)
```

### 7.3 이미지 URL 생성

```ruby
# 뷰에서 사용
<%= image_tag post.images.first %>

# URL만 필요한 경우
url_for(post.images.first)
```

---

## 8. 시드 데이터 (선택)

```ruby
# db/seeds.rb
3.times do |i|
  Post.create!(
    title: "테스트 로그 #{i + 1}",
    content: "이것은 #{i + 1}번째 테스트 로그입니다.\n\n여러 줄의 내용을 포함할 수 있습니다."
  )
end

puts "Created #{Post.count} posts"
```

---

## Decision Log

| 날짜 | 결정 | 이유 |
|------|------|------|
| 2024-01 | SQLite3 선택 | 개발 환경 간소화, 파일 기반으로 백업 용이 |
| 2024-01 | Active Storage 선택 | Rails 내장, 별도 설정 불필요 |
| 2024-01 | has_many_attached 사용 | 다중 이미지 첨부 요구사항 충족 |
| 2024-01 | default_scope 사용 | 항상 최신순 정렬 요구사항 |
| 2024-01 | 로컬 디스크 저장 | MVP 단계, 클라우드 불필요 |
