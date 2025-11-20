# lib/my_gem/jwt_service.rb

require 'jwt'

class JwtService
  SECRET_KEY = 'mysecretkey'  # secret key to sign the Tokens

  # this Method creates a JWT for an user
  def self.encode(user_id)
    payload = { user_id: user_id, exp: Time.now.to_i + 3600 }  # exire time in 1 hour
    JWT.encode(payload, SECRET_KEY, 'HS256')  # HS256 is the algorithm used for signing the token
  end

  # this Method decodes a JWT and returns the payload
  def self.decode(token)
    decoded_token = JWT.decode(token, SECRET_KEY, true, algorithm: 'HS256')
    decoded_token[0]  # give back the payload
  rescue JWT::DecodeError
    nil  # if the token is invalid, return nil
  end
end
