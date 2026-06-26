require "test_helper"

class AuthenticationControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create!(
      name: "Lalitha",
      email: "lalitha@gmail.com",
      password: "123456"
    )
  end

  test "should login successfully" do
    post "/login", params: {
      email: "lalitha@gmail.com",
      password: "123456"
    }

    assert_response :success

    response_body = JSON.parse(response.body)

    assert_equal "Login successful", response_body["message"]
    assert_not_nil response_body["token"]
  end

  test "should not login with invalid password" do
    post "/login", params: {
      email: "lalitha@gmail.com",
      password: "wrongpassword"
    }

    assert_response :unauthorized

    response_body = JSON.parse(response.body)

    assert_equal "Invalid email or password", response_body["error"]
  end
end