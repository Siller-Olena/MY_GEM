# lib/my_gem/my_gem.rb

require_relative 'jwt_service'

class MyGem
  def initialize(user_id)
    @user_id = user_id
  end

  # this Method generates a JWT for the user
  def generate_jwt
    JwtService.encode(@user_id)  # generate a JWT using the JwtService
  end

  # returns the user_id if the JWT is valid, otherwise nil
  def validate_jwt(token)
    decoded_token = JwtService.decode(token)  # try to decode the token
    if decoded_token
      decoded_token['user_id']  # return user_id if valid
    else
      nil  # if invalid, return nil
    end
  end
end
