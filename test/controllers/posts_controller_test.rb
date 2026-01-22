require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @post = posts(:one)
    @admin_passcode = ENV["ADMIN_PASSCODE"] || "pcdcac"
  end

  test "should get index" do
    get posts_url
    assert_response :success
  end

  test "should get show" do
    get post_url(@post)
    assert_response :success
  end

  test "should redirect new when not authenticated" do
    get new_post_url
    assert_redirected_to passcode_posts_url(return_to: new_post_path)
  end

  test "should get new when authenticated" do
    post verify_passcode_posts_url, params: { passcode: @admin_passcode }
    get new_post_url
    assert_response :success
  end

  test "should create post when authenticated" do
    post verify_passcode_posts_url, params: { passcode: @admin_passcode }
    assert_difference("Post.count") do
      post posts_url, params: { post: { content: @post.content, title: "새 로그" } }
    end

    assert_redirected_to post_url(Post.order(created_at: :desc).first)
  end

  test "should redirect edit when not authenticated" do
    get edit_post_url(@post)
    assert_redirected_to passcode_posts_url(return_to: edit_post_path(@post))
  end

  test "should get edit when authenticated" do
    post verify_passcode_posts_url, params: { passcode: @admin_passcode }
    get edit_post_url(@post)
    assert_response :success
  end

  test "should update post when authenticated" do
    post verify_passcode_posts_url, params: { passcode: @admin_passcode }
    patch post_url(@post), params: { post: { content: @post.content, title: "수정된 제목" } }
    assert_redirected_to post_url(@post)
    @post.reload
    assert_equal "수정된 제목", @post.title
  end

  test "should destroy post when authenticated" do
    post verify_passcode_posts_url, params: { passcode: @admin_passcode }
    assert_difference("Post.count", -1) do
      delete post_url(@post)
    end

    assert_redirected_to posts_url
  end

  test "should fail verification with wrong passcode" do
    post verify_passcode_posts_url, params: { passcode: "wrong" }
    assert_response :unprocessable_entity # render :passcode with status 422
    assert_not session[:passcode_verified]
  end
end
