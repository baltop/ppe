# Coding Convention & AI Collaboration Guide - VLog

> Ruby on Rails 8 프로젝트를 위한 코딩 규칙과 AI 협업 가이드입니다.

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
| 7 | Out-of-scope | 사용자 인증, 댓글, 카테고리 |
| 8 | Top 리스크 | Rails 8 / Ruby 4 호환성 |
| 9 | 완화/실험 | 공식 문서 참조, 커뮤니티 활용 |
| 10 | 다음 단계 | 프로젝트 생성 및 구현 |

---

## 1. 핵심 원칙

### 1.1 Rails Way 따르기

- **Convention over Configuration**: Rails 규칙을 따르면 설정이 최소화됨
- **DRY (Don't Repeat Yourself)**: 중복 코드 제거
- **RESTful Routes**: 리소스 기반 라우팅

### 1.2 코드 품질 원칙

| 원칙 | 설명 |
|------|------|
| 가독성 | 코드는 작성하는 것보다 읽히는 횟수가 많다 |
| 단순성 | 복잡한 해결책보다 단순한 해결책 선호 |
| 테스트 | 주요 기능은 테스트로 검증 |

---

## 2. 프로젝트 구조

### 2.1 디렉토리 구조

```
ppe/
├── app/
│   ├── controllers/
│   │   ├── application_controller.rb   # 기본 컨트롤러
│   │   └── posts_controller.rb         # Post CRUD 컨트롤러
│   ├── models/
│   │   ├── application_record.rb       # 기본 모델
│   │   └── post.rb                     # Post 모델
│   ├── views/
│   │   ├── layouts/
│   │   │   └── application.html.erb    # 기본 레이아웃
│   │   └── posts/
│   │       ├── index.html.erb          # 목록 페이지
│   │       ├── show.html.erb           # 상세 페이지
│   │       ├── new.html.erb            # 새 글 작성
│   │       ├── edit.html.erb           # 글 수정
│   │       └── _form.html.erb          # 공통 폼 (Partial)
│   └── helpers/
│       └── application_helper.rb       # 뷰 헬퍼
├── config/
│   ├── routes.rb                       # 라우팅 설정
│   ├── database.yml                    # DB 설정
│   └── storage.yml                     # Active Storage 설정
├── db/
│   ├── migrate/                        # 마이그레이션 파일
│   ├── schema.rb                       # 스키마 (자동 생성)
│   └── seeds.rb                        # 시드 데이터
├── storage/                            # 업로드된 파일 저장
├── test/                               # 테스트 파일
├── docs/
│   └── planning/                       # 기획 문서
├── design/                             # 디자인 목업
├── Gemfile                             # Ruby 의존성
└── README.md
```

### 2.2 파일별 책임

| 파일 | 책임 |
|------|------|
| Controller | HTTP 요청 처리, 모델 호출, 뷰 렌더링 |
| Model | 비즈니스 로직, 유효성 검사, DB 접근 |
| View | HTML 렌더링, 데이터 표시 |
| Helper | 뷰에서 사용하는 재사용 가능한 메서드 |
| Partial | 재사용 가능한 뷰 조각 (`_`로 시작) |

---

## 3. 네이밍 규칙

### 3.1 Ruby / Rails

| 대상 | 규칙 | 예시 |
|------|------|------|
| 파일명 | snake_case | `posts_controller.rb` |
| 클래스명 | PascalCase | `PostsController` |
| 모듈명 | PascalCase | `ApplicationHelper` |
| 메서드명 | snake_case | `post_params` |
| 변수명 | snake_case | `current_post` |
| 상수명 | SCREAMING_SNAKE_CASE | `MAX_IMAGE_SIZE` |

### 3.2 데이터베이스

| 대상 | 규칙 | 예시 |
|------|------|------|
| 테이블명 | 복수형, snake_case | `posts` |
| 컬럼명 | snake_case | `created_at` |
| 외래키 | 단수형_id | `post_id` |
| 인덱스 | idx_테이블_컬럼 | `idx_posts_created_at` |

### 3.3 뷰 파일

| 대상 | 규칙 | 예시 |
|------|------|------|
| 뷰 파일 | snake_case | `index.html.erb` |
| Partial | `_`로 시작 | `_form.html.erb` |
| Layout | snake_case | `application.html.erb` |

### 3.4 라우트

| 대상 | 규칙 | 예시 |
|------|------|------|
| 리소스 | 복수형 | `resources :posts` |
| 커스텀 액션 | snake_case | `delete_image` |

---

## 4. 코딩 스타일

### 4.1 Ruby 스타일

```ruby
# 좋은 예
class PostsController < ApplicationController
  before_action :set_post, only: [:show, :edit, :update, :destroy]

  def index
    @posts = Post.all
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :content, images: [])
  end
end

# 나쁜 예 - 피할 것
class postsController < ApplicationController  # PascalCase 미준수
  def Index  # snake_case 미준수
    @Posts = Post.all  # 변수는 소문자
  end
end
```

### 4.2 들여쓰기

- **스페이스 2칸** (탭 사용 금지)
- 줄 끝 공백 제거

### 4.3 문자열

```ruby
# 보간이 필요한 경우 쌍따옴표
"Hello, #{name}!"

# 보간이 없는 경우 작은따옴표도 가능
'Hello, World!'

# 긴 문자열
message = <<~TEXT
  여러 줄에 걸친
  긴 문자열입니다.
TEXT
```

### 4.4 조건문

```ruby
# 한 줄 조건문 (짧은 경우)
redirect_to posts_path if @post.destroy

# 여러 줄 조건문
if @post.save
  redirect_to @post, notice: '저장되었습니다.'
else
  render :new, status: :unprocessable_entity
end

# unless는 부정 조건에만 사용
render :new unless @post.valid?
```

---

## 5. ERB 템플릿 스타일

### 5.1 기본 규칙

```erb
<%# 주석 %>

<%# 루비 코드 실행 (출력 없음) %>
<% @posts.each do |post| %>
  ...
<% end %>

<%# 루비 코드 실행 + 출력 %>
<%= post.title %>

<%# HTML escape 없이 출력 (주의!) %>
<%== raw_html %>
```

### 5.2 Tailwind 클래스 정렬

```erb
<%# 클래스가 많은 경우 - 한 줄로 %>
<button class="bg-blue-500 hover:bg-blue-600 text-white px-4 py-2 rounded">
  저장
</button>

<%# 매우 긴 경우 - 여러 줄로 분리 %>
<%= f.submit "저장", 
    class: "bg-blue-500 hover:bg-blue-600 text-white px-4 py-2 rounded cursor-pointer" %>
```

### 5.3 Partial 사용

```erb
<%# Partial 렌더링 %>
<%= render "form", post: @post %>

<%# 컬렉션 렌더링 %>
<%= render partial: "post", collection: @posts %>
```

---

## 6. 컨트롤러 패턴

### 6.1 RESTful 액션

```ruby
class PostsController < ApplicationController
  # GET /posts
  def index
    @posts = Post.all
  end

  # GET /posts/:id
  def show
    @post = Post.find(params[:id])
  end

  # GET /posts/new
  def new
    @post = Post.new
  end

  # POST /posts
  def create
    @post = Post.new(post_params)
    if @post.save
      redirect_to @post, notice: '로그가 작성되었습니다.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /posts/:id/edit
  def edit
    @post = Post.find(params[:id])
  end

  # PATCH/PUT /posts/:id
  def update
    @post = Post.find(params[:id])
    if @post.update(post_params)
      redirect_to @post, notice: '로그가 수정되었습니다.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /posts/:id
  def destroy
    @post = Post.find(params[:id])
    @post.destroy
    redirect_to posts_path, notice: '로그가 삭제되었습니다.'
  end
end
```

### 6.2 before_action으로 중복 제거

```ruby
class PostsController < ApplicationController
  before_action :set_post, only: [:show, :edit, :update, :destroy, :delete_image]

  # ... 액션들 ...

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :content, images: [])
  end
end
```

### 6.3 Strong Parameters

```ruby
# 항상 Strong Parameters 사용
def post_params
  params.require(:post).permit(:title, :content, images: [])
end

# 절대 금지: params를 직접 사용
# Post.new(params[:post])  # 보안 취약점!
```

---

## 7. 모델 패턴

### 7.1 유효성 검사

```ruby
class Post < ApplicationRecord
  # 연관 관계
  has_many_attached :images

  # 유효성 검사
  validates :title, presence: true, length: { maximum: 255 }
  validates :content, presence: true

  # 스코프
  default_scope { order(created_at: :desc) }

  # 커스텀 스코프 (필요시)
  scope :recent, -> { limit(10) }
end
```

### 7.2 콜백 (주의해서 사용)

```ruby
# 필요한 경우에만 사용
class Post < ApplicationRecord
  # 이미지는 Active Storage가 자동으로 정리
  # 추가 콜백 불필요
end
```

---

## 8. 테스트

### 8.1 테스트 구조

```
test/
├── controllers/
│   └── posts_controller_test.rb
├── models/
│   └── post_test.rb
├── fixtures/
│   └── posts.yml
└── test_helper.rb
```

### 8.2 모델 테스트

```ruby
# test/models/post_test.rb
require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "should not save post without title" do
    post = Post.new(content: "내용")
    assert_not post.save, "제목 없이 저장됨"
  end

  test "should not save post without content" do
    post = Post.new(title: "제목")
    assert_not post.save, "내용 없이 저장됨"
  end

  test "should save valid post" do
    post = Post.new(title: "제목", content: "내용")
    assert post.save, "유효한 post 저장 실패"
  end
end
```

### 8.3 컨트롤러 테스트

```ruby
# test/controllers/posts_controller_test.rb
require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @post = posts(:one)
  end

  test "should get index" do
    get posts_url
    assert_response :success
  end

  test "should get new" do
    get new_post_url
    assert_response :success
  end

  test "should create post" do
    assert_difference("Post.count") do
      post posts_url, params: { post: { title: "새 제목", content: "새 내용" } }
    end
    assert_redirected_to post_url(Post.last)
  end

  test "should show post" do
    get post_url(@post)
    assert_response :success
  end

  test "should destroy post" do
    assert_difference("Post.count", -1) do
      delete post_url(@post)
    end
    assert_redirected_to posts_url
  end
end
```

### 8.4 테스트 실행

```bash
# 전체 테스트
rails test

# 특정 파일
rails test test/models/post_test.rb

# 특정 테스트
rails test test/models/post_test.rb:5
```

---

## 9. Git 워크플로우

### 9.1 브랜치 전략

```
main              # 메인 브랜치
└── feature/*     # 기능 브랜치
    ├── feature/post-crud
    ├── feature/image-upload
    └── fix/image-delete
```

### 9.2 커밋 메시지

```
<type>: <subject>

<body (선택)>
```

**타입:**
| 타입 | 설명 |
|------|------|
| feat | 새 기능 |
| fix | 버그 수정 |
| refactor | 리팩토링 |
| style | 코드 스타일 (기능 변경 없음) |
| docs | 문서 |
| test | 테스트 |
| chore | 기타 (설정 등) |

**예시:**
```
feat: Post CRUD 기능 구현

- PostsController 생성
- Post 모델 유효성 검사 추가
- 기본 뷰 템플릿 작성
```

### 9.3 커밋 단위

- **작은 단위로 자주 커밋**
- 하나의 커밋 = 하나의 논리적 변경
- 동작하는 상태에서 커밋

---

## 10. AI 협업 가이드

### 10.1 프롬프트 템플릿

```
## 작업
{{무엇을 해야 하는지 구체적으로}}

## 참조 문서
- PRD 섹션 {{번호}}
- TRD 섹션 {{번호}}
- Database Design 섹션 {{번호}}

## 제약 조건
- Rails 8 / Ruby 4 사용
- Tailwind CSS 사용
- 기존 코드 패턴 따르기

## 예상 결과
- {{생성될 파일}}
- {{기대 동작}}
```

### 10.2 좋은 요청 예시

```
PostsController의 create 액션을 구현해주세요.

참조:
- TRD 섹션 7 (API 설계)
- Database Design의 Post 테이블 구조

요구사항:
- Strong Parameters 사용
- 저장 성공 시 show 페이지로 리다이렉트
- 저장 실패 시 new 폼 다시 렌더링
- Flash 메시지 표시
```

### 10.3 피해야 할 요청

```
# 너무 모호함
컨트롤러 만들어줘

# 컨텍스트 없음
버그 고쳐줘

# 너무 큰 범위
전체 앱 만들어줘
```

### 10.4 오류 보고 시

```
## 에러 메시지
{{전체 에러 메시지}}

## 관련 코드
{{문제가 발생한 코드}}

## 재현 단계
1. {{단계 1}}
2. {{단계 2}}

## 이미 시도한 것
- {{시도 1}}
- {{시도 2}}
```

---

## 11. 보안 체크리스트

### 11.1 필수 적용

- [x] Strong Parameters 사용
- [x] CSRF 토큰 (Rails 기본)
- [x] 파일 MIME 타입 검증 (Active Storage)
- [x] SQL Injection 방지 (Active Record 사용)

### 11.2 주의 사항

```ruby
# 안전: Active Record 메서드 사용
Post.find(params[:id])
Post.where(title: params[:title])

# 위험: Raw SQL 직접 사용 금지
Post.where("title = '#{params[:title]}'")  # SQL Injection 취약
```

---

## Decision Log

| 날짜 | 결정 | 이유 |
|------|------|------|
| 2024-01 | Rails Convention 준수 | 학습 목적, 표준 패턴 익히기 |
| 2024-01 | Minitest 사용 | Rails 기본, 별도 설정 불필요 |
| 2024-01 | ERB 템플릿 사용 | Rails 기본, 학습 곡선 낮음 |
| 2024-01 | feature 브랜치 전략 | 단순한 프로젝트에 적합 |
