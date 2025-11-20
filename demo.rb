# demo.rb

require_relative 'lib/my_gem/my_gem'

# user-id für den JWT
user_id = 'Olena'

# create an instance of MyGem
my_gem = MyGem.new(user_id)

# generate a JWT
token = my_gem.generate_jwt
puts "Generate JWT: #{token}"

# token validation
decoded_user_id = my_gem.validate_jwt(token)
if decoded_user_id
  puts "Token is valid! User-ID: #{decoded_user_id}"
else
  puts "Token is invalid!"
end
