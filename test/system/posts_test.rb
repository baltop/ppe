require "application_system_test_case"

class PostsTest < ApplicationSystemTestCase
  setup do
    @post = posts(:one)
    @admin_passcode = ENV["ADMIN_PASSCODE"] || "pcdcac"
  end

  test "visiting the index" do
    visit posts_url
    assert_selector "h1", text: "로그 목록"
  end

  test "creating a Post" do
    visit posts_url
    click_on "새 글 작성"

    # 패스코드 인증
    fill_in "passcode", with: @admin_passcode
    click_on "확인"

    fill_in "제목", with: "시스템 테스트 로그"
    fill_in "내용", with: "시스템 테스트 중입니다."
    click_on "작성"

    assert_text "로그가 작성되었습니다."
    assert_text "시스템 테스트 로그"
  end

  test "updating a Post" do
    visit post_url(@post)
    click_on "수정"

    # 패스코드 인증
    fill_in "passcode", with: @admin_passcode
    click_on "확인"

    fill_in "제목", with: "수정된 로그"
    click_on "수정"

    assert_text "로그가 수정되었습니다."
    assert_text "수정된 로그"
  end

  test "destroying a Post" do
    visit post_url(@post)
    
    # 패스코드 인증 필요 (삭제 버튼 클릭 시 바로 삭제가 아니라 인증 체크가 선행되어야 함)
    # 하지만 현재 구현상 destroy 액션 호출 시 리다이렉트되므로, UI에서 삭제 버튼 누를 때 흐름 확인 필요
    # 보통 삭제 버튼 -> confirm -> delete request -> require_passcode filter -> redirect to passcode
    
    # 먼저 인증을 수행해둠
    visit passcode_posts_url
    fill_in "passcode", with: @admin_passcode
    click_on "확인"

    visit post_url(@post)
    accept_confirm do
      click_on "삭제"
    end

    assert_text "로그가 삭제되었습니다."
  end
end
