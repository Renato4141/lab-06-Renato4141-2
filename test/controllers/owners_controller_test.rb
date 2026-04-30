require "test_helper"

class OwnersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @owner = owners(:one)
  end

  test "should get index" do
    get owners_url
    assert_response :success
  end

  test "should show owner" do
    get owner_url(@owner)
    assert_response :success
  end

  test "should create owner with valid params" do
    assert_difference("Owner.count") do
      post owners_url, params: {
        owner: {
          first_name: "Juan",
          last_name: "Perez",
          email: "juan@test.com",
          phone: "123456789"
        }
      }
    end

    assert_redirected_to owner_url(Owner.last)
    assert_equal "Owner created successfully", flash[:notice]
  end

  test "should not create owner with invalid params" do
    post owners_url, params: {
      owner: {
        first_name: nil
      }
    }

    assert_response :unprocessable_entity
  end

  test "should update owner" do
    patch owner_url(@owner), params: {
      owner: { first_name: "NuevoNombre" }
    }

    assert_redirected_to owner_url(@owner)
  end

  test "should destroy owner" do
    assert_difference("Owner.count", -1) do
      delete owner_url(@owner)
    end

    assert_redirected_to owners_url
    assert_nil Owner.find_by(id: @owner.id)
  end
end