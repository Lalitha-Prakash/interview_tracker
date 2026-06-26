require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  test "should create user successfully" do
    post "/signup", params: {
      name: "Lalitha",
      email: "lalitha@gmail.com",
      password: "123456"
    }

    assert_response :created
  end

  test "should not create user without email" do
    post "/signup", params: {
      name: "Lalitha",
      password: "123456"
    }

    assert_response :unprocessable_entity
  end
end