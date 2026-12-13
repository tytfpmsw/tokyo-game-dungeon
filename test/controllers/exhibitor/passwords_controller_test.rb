require "test_helper"

class Exhibitor::PasswordsControllerTest < ActionDispatch::IntegrationTest
  setup do
    host! 'exhibitor.example.com'
    @exhibitor = exhibitors(:newbie)
  end

  test "should get new" do
    get new_exhibitor_password_url
    assert_response :success
  end

  test "should send reset password email" do
    assert_emails 1 do
      post exhibitor_password_url, params: { exhibitor: { email: @exhibitor.email } }
    end
    assert_redirected_to new_exhibitor_session_url
    mail = ActionMailer::Base.deliveries.last
    assert_equal [@exhibitor.email], mail.to
    assert_equal ['system@gamedungeon.jp'], mail.from
    assert_includes mail.body.to_s, '://exhibitor.'
  end

  test "should reset password with token" do
    token = @exhibitor.send_reset_password_instructions
    get edit_exhibitor_password_url(reset_password_token: token)
    assert_response :success

    put exhibitor_password_url, params: { exhibitor: { reset_password_token: token, password: 'newpassword', password_confirmation: 'newpassword' } }
    assert_redirected_to exhibitor_root_url
    assert @exhibitor.reload.valid_password?('newpassword')
  end
end
